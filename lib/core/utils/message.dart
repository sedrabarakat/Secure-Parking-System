class ErrorMessage {
  static const String server = 'حدث خطأ!';
  static const String unauthenticated = 'غير مسموح بالوصول!';
  static const String invalidRequestBody =
      'يوجد خطأ في المعلومات التي أدخلتها!';
  static const String accountAlreadyTaken = 'الحساب مسجل مسبقاً';
  static const String emailPasswordNotMatch =
      'البريد الإلكتروني وكلمة المرور غير متطابقتين';
  static const String incorrectPassword = 'كلمة المرور الحالية غير صحيحة';
  static const String emailNotExist = 'البريد الإلكتروني غير مسجل مسبقاً';
  static const String offline = 'لا يوجد اتصال في الإنترنت!';
  static const String cardNotFound =
      'البطاقة التي تريد شحن الرصيد منها غير موجودة';
  static const String meterNotFound = 'عداد الكهرباء الذي تود شحنه غير موجود';
  static const String receiverNotFound = 'المستلم الذي ادخلته غير موجود';
  static const String userNotFound = 'رقم الحساب الذي ادحلته غير موجود';
  static const String insufficientBalance = 'ليس لديك رصيد كافي';

  static const String googleSignIn = 'حدث خطأ اثناء تسجيل الدخول بواسطة غوغل';

  static const String cleanBillsShouldPaidBefore = 'يجب دفع رسوم النظافة أولا';
  static const String allMonthBillsPaidException =
      'لا يوجد رسوم نظافة مستحقة الدفع لهذا العداد';
  static const String monthBillPaidBeforeException =
      'رسوم النظافة لهذا الشهر مدفوعة من قبل';
}

class DoneMessage {
  static const String register = 'تم إنشاء الحساب بنجاح';
  static const String login = 'مرحباً بك';
  static const String updateUser = 'تم تعديل المعلومات بنجاح';
  static const String resetPassword = 'تم تغيير كلمة المرور بنجاح';
  static const String changePassword = 'تم تغيير كلمة المرور بنجاح';
  static const String completeRegister = 'ادخل معلوماتك لتسجيل الحساب';
  // static const String rechargeBalance = 'تم شحن الرصيد بنجاح';
  // static const String rechargeMeter = 'تم شحن عداد الكهرباء بنجاح';
  // static const String transfer = 'تم تحويل الرصيد بنجاح';
}
