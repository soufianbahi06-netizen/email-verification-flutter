import 'package:mailer/mailer.dart' as mailer;
import 'package:uuid/uuid.dart';

class EmailService {
  // ⚠️ تعديل هذه البيانات بـ بيانات بريدك الفعلية
  static const String _senderEmail = 'your-email@gmail.com';
  static const String _senderPassword = 'your-app-password';

  Future<bool> sendVerificationEmail(String recipientEmail) async {
    try {
      const uuid = Uuid();
      final token = uuid.v4();
      final verificationLink = 'https://yourapp.com/verify?token=$token';

      final smtpServer = mailer.gmail(_senderEmail, _senderPassword);

      final message = mailer.Message()
        ..from = mailer.Address(_senderEmail, 'تطبيق التحقق')
        ..recipients.add(recipientEmail)
        ..subject = 'تأكيد البريد الإلكتروني ✓'
        ..html = _buildEmailHtml(recipientEmail, verificationLink);

      await mailer.send(message, smtpServer);
      print('✓ تم الإرسال إلى: $recipientEmail');
      return true;
    } catch (e) {
      print('✗ خطأ: $e');
      return false;
    }
  }

  String _buildEmailHtml(String email, String link) {
    return '''
    <!DOCTYPE html>
    <html dir="rtl" lang="ar">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            * { margin: 0; padding: 0; }
            body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f5f5f5; }
            .container { max-width: 500px; margin: 30px auto; background-color: white; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); overflow: hidden; }
            .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; text-align: center; }
            .header h1 { font-size: 28px; margin-bottom: 5px; }
            .content { padding: 30px; text-align: right; }
            .content p { color: #555; line-height: 1.8; margin-bottom: 15px; }
            .verification-box { background-color: #f0f4ff; border-right: 4px solid #667eea; padding: 15px; border-radius: 5px; margin: 20px 0; }
            .verification-box p { margin: 0; color: #667eea; font-weight: bold; }
            .btn { display: inline-block; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 12px 40px; text-decoration: none; border-radius: 5px; margin: 20px 0; font-weight: bold; }
            .btn:hover { opacity: 0.9; }
            .footer { background-color: #f9f9f9; padding: 20px; text-align: center; color: #999; font-size: 12px; }
            .security-note { background-color: #fff3cd; border: 1px solid #ffc107; padding: 10px; border-radius: 5px; font-size: 12px; color: #856404; margin-top: 15px; }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>✓ تأكيد البريد الإلكتروني</h1>
                <p>شكراً لتسجيلك معنا</p>
            </div>
            <div class="content">
                <p>مرحباً،</p>
                <p>تم استقبال طلب تأكيد البريد الإلكتروني الخاص بك. اضغط على الزر أدناه لتأكيد حسابك:</p>
                <div class="verification-box">
                    <p>البريد المسجل: $email</p>
                </div>
                <center>
                    <a href="$link" class="btn">تأكيد البريد الإلكتروني</a>
                </center>
                <p>أو انسخ هذا الرابط في متصفحك:</p>
                <p style="word-break: break-all; font-size: 12px; color: #667eea;">$link</p>
                <div class="security-note">
                    <strong>⚠️ تنبيه أمان:</strong> إذا لم تقم أنت بهذا الطلب، يرجى تجاهل هذا البريد.
                </div>
                <p style="margin-top: 20px; color: #999; font-size: 13px;">سينتهي صلاحية هذا الرابط بعد 24 ساعة.</p>
            </div>
            <div class="footer">
                <p>© 2026 تطبيق التحقق من البريد الإلكتروني</p>
                <p>جميع الحقوق محفوظة</p>
            </div>
        </div>
    </body>
    </html>
    ''';
  }
}