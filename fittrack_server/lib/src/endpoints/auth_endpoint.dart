import 'package:serverpod/serverpod.dart';
import 'dart:math';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../generated/protocol.dart';
import 'package:mailer/mailer.dart' as mailer; // <-- Add 'as mailer' here
import 'package:mailer/smtp_server.dart';

class AuthEndpoint extends Endpoint {
  
  Future<bool> registerUser(Session session, User user) async {
    try {
      await User.db.deleteWhere(
        session,
        where: (t) => t.email.equals(user.email),
      );

      // 🚀 FIX: Calculate exactly 10 minutes from right now as a raw number string
      var futureExpiryMs = DateTime.now().millisecondsSinceEpoch + (10 * 60 * 1000);
      
      // We temporarily misuse or map this into your existing string/date field to bypass re-generating models
      // If user.otpExpiry accepts a DateTime, we will assign it a clean UTC time from milliseconds:
      user.otpExpiry = DateTime.fromMillisecondsSinceEpoch(futureExpiryMs, isUtc: true);
      
      var emailOtp = (100000 + Random().nextInt(900000)).toString();
      var phoneOtp = (100000 + Random().nextInt(900000)).toString();

      user.emailOtpHash = base64Encode(utf8.encode(emailOtp));
      user.phoneOtpHash = base64Encode(utf8.encode(phoneOtp));
      
      user.emailVerified = false;
      user.phoneVerified = false;

      await User.db.insertRow(session, user);

      await _sendEmail(session, user.email, "Your FitTrack Code is $emailOtp");
      await routePhoneMessage(session, user.phone, "Your FitTrack 2FA authentication token is $phoneOtp");
      
      return true;
    } catch (e) {
      session.log("Error inside registration cycle pipeline: $e", level: LogLevel.error);
      return false;
    }
  }

  Future<bool> verifyOtp(Session session, String email, String emailOtp, String phoneOtp) async {
    // 1. Fetch the user row from PostgreSQL by email
    var user = await User.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );

    // 🚀 FIX: If no user matches, return false immediately and exit safely
    if (user == null) {
      session.log("Verification failed: No user found with email [$email]", level: LogLevel.warning);
      return false;
    }

    // 2. Validate Expiration using UTC standards (Now safe from null-pointer crashes! 🎉)
    // 🚀 TIMEZONE-PROOF FIX: Check if the current time has actually overtaken the expiry time, ignoring zone tags
    var now = DateTime.now();
    
    // If the database altered the zone, checking if the difference is negative guarantees precise duration evaluation
    if (user.otpExpiry == null || user.otpExpiry!.difference(now).isNegative) {
      session.log("Verification timeout for user: ${user.email} | Database value: ${user.otpExpiry} vs System Now: $now", level: LogLevel.warning);
      return false;
    }

    // 3. Re-hash incoming tokens to cross-verify against database records
    var expectedEmailHash = base64Encode(utf8.encode(emailOtp));
    var expectedPhoneHash = base64Encode(utf8.encode(phoneOtp));

    if (user.emailOtpHash == expectedEmailHash && user.phoneOtpHash == expectedPhoneHash) {
      // 4. Update verification status flags on matching success
      user.emailVerified = true;
      user.phoneVerified = true;
      
      await User.db.updateRow(session, user);
      
      session.log("🔐 User [${user.email}] successfully passed dual-channel authentication validation!", level: LogLevel.info);
      return true;
    }

    session.log("Verification failed: Invalid credentials entered for user [${user.email}]", level: LogLevel.warning);
    return false;
  }

  Future<bool> requestEmailChange(Session session, int userId, String newEmail) async {
    var user = await User.db.findById(session, userId);
    if (user == null) return false;

    var updateOtp = (100000 + Random().nextInt(900000)).toString();
    user.pendingEmail = newEmail;
    user.emailOtpHash = base64Encode(utf8.encode(updateOtp));
    user.otpExpiry = DateTime.now().add(const Duration(minutes: 15));
    
    await User.db.updateRow(session, user);

    await _sendEmail(session, user.email, "Security Warning: A request was submitted to change your FitTrack profile email. Code: $updateOtp");
    await _sendEmail(session, newEmail, "Confirm your new email setup for FitTrack using registration code: $updateOtp");
    
    return true;
  }

  Future<bool> routePhoneMessage(Session session, String phoneNumber, String message) async {
    final whatsappUrl = Uri.parse('https://graph.facebook.com/v17.0/YOUR_META_PHONE_NUMBER_ID/messages');
    final apiToken = 'YOUR_META_PERMANENT_ACCESS_TOKEN';

    try {
      var response = await http.post(
        whatsappUrl,
        headers: {
          'Authorization': 'Bearer $apiToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "messaging_product": "whatsapp",
          "to": phoneNumber,
          "type": "template",
          "template": {
            "name": "fittrack_auth_verification",
            "language": {"code": "en_US"},
            "components": [
              {
                "type": "body",
                "parameters": [
                  {"type": "text", "text": message}
                ]
              }
            ]
          }
        }),
      );

      if (response.statusCode != 200) {
        await _executeFallbackSmsProvider(session, phoneNumber, message);
      }
      return true;
    } catch (e) {
      await _executeFallbackSmsProvider(session, phoneNumber, message);
      return false;
    }
  }

  Future<void> _executeFallbackSmsProvider(Session session, String phone, String msg) async {
    final String accountSid = 'ACbc63764878e91fbfdf6bb23c3829be76'; 
    final String authToken = '107a8918e86245680f9c4a2311d4e39a';
    final String twilioNumber = '+17374231505';

    final url = Uri.parse('https://api.twilio.com/2010-04-01/Accounts/$accountSid/Messages.json');

    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Basic ' + base64Encode(utf8.encode('$accountSid:$authToken')),
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'From': twilioNumber,
          'To': phone,
          'Body': msg,
        },
      );

      if (response.statusCode == 201) {
        session.log("🔥 Live SMS text message successfully pushed to $phone via Twilio!", level: LogLevel.info);
      } else {
        session.log("Failed to dispatch SMS text. Status Code: ${response.statusCode}, Body: ${response.body}", level: LogLevel.error);
      }
    } catch (e) {
      session.log("Network error connecting to Twilio API routing relays: $e", level: LogLevel.error);
    }
  }

 Future<void> _sendEmail(Session session, String email, String body) async {
    final String username = 'deekshithagudise@gmail.com'; // ⚠️ Double-check this spelling!
    final String appPassword = 'gxuoneztpxmzsplz'; // <-- Must be exactly 16 letters with NO spaces

    final smtpServer = gmail(username, appPassword);

    final message = mailer.Message()
      ..from = mailer.Address(username, 'FitTrack Authenticator')
      ..recipients.add(email)
      ..subject = 'Your FitTrack Secure Verification Code'
      ..text = body;

    try {
      await mailer.send(message, smtpServer);
      session.log("✉️ Real email token dispatched successfully to [$email] via Gmail SMTP!", level: LogLevel.info);
    } catch (e) {
      session.log("Network error connecting to Gmail SMTP routing relays: $e", level: LogLevel.error);
    }
  }// <-- This closes the _sendEmail method cleanly
}