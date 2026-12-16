class ARLanguage {
  static Map<String, String> get map => {
    //!--- general -------
    '404_status_error_message': 'المستخدم غير موجود',
    '401_status_error_message': 'حدث خطأ في المصادقة',
    '400_status_error_message': 'طلب غير صالح',
    '500_status_error_message': 'حدث خطأ في الخادم',
    '503_status_error_message': 'الخدمة غير متاحة مؤقتاً',
    'call_unknown_error': 'حدث خطأ غير معروف',
    'search_any_think_you_want': 'ابحث عن أي شيء تريده',
    'session_expired': 'انتهت الجلسة، الرجاء تسجيل الدخول مجدداً',

    'general_attention': 'تنبيه',
    'general_information': 'معلومات',
    'general_ok': 'موافق',
    'general_yes': 'نعم',
    'general_no': 'لا',
    'general_delete': '!! حذف',
    'general_confirm_delete_message': 'تأكيد حذف البيانات',
    'general_field_required': 'الحقل مطلوب',
    'general_save': 'حفظ',
    'general_save_continue': 'حفظ ومتابعة',
    'general_edit': 'تعديل',
    'general_cancel': 'إلغاء',
    'general_confirm': 'تأكيد',
    'general_add_new': 'إضافة جديد',
    'general_logout': '!! تسجيل الخروج',
    'general_confirm_logout_message': 'تأكيد تسجيل الخروج',
    'general_confirm_cancel_message': 'تأكيد عملية الإلغاء',
    'general_all': 'الكل',
    'general_check_connection': 'يرجى التحقق من اتصالك بالإنترنت',
    'general_open_settings': 'فتح الإعدادات',
    'general_active_gps':
        'يتطلب التطبيق تفعيل خدمات الموقع ليعمل بشكل صحيح. يرجى تفعيلها من إعدادات الجهاز.',
    'general_active_location':
        'يتطلب التطبيق إذن الموقع ليعمل بشكل صحيح. يرجى منحه الإذن.',
    'general_permission_denied':
        'تم رفض إذن الموقع نهائيًا. يرجى تفعيله من إعدادات التطبيق.',

    'login_button_text': 'تسجيل الدخول',
    'arabic_language': 'اللغة العربية',
    'english_language': 'اللغة الإنجليزية',
    'turkish_language': 'اللغة التركية',

    //!--- auth / login -------
    'login_title': 'تسجيل الدخول',
    'login_subtitle': 'أدخل بريدك الإلكتروني وكلمة المرور',
    'email_hint': 'البريد الإلكتروني',
    'email_required': 'البريد الإلكتروني مطلوب',
    'email_invalid': 'البريد الإلكتروني غير صحيح',
    'password_hint': 'كلمة المرور',
    'password_required': 'كلمة المرور مطلوبة',
    'password_min_length': 'كلمة المرور يجب ألا تقل عن 6 أحرف',
    'remember_me': 'تذكرني',
    'forgot_password': 'نسيت كلمة المرور',
    'login_button': 'تسجيل ',
    'or_continue_with': 'أو المتابعة مع',
    'apple_button': 'Apple',
    'google_button': 'Google',
    'no_account': 'ليس لديك حساب؟',
    'create_account': 'إنشاء حساب',
    'google_sign_in_cancelled': 'تم إلغاء تسجيل الدخول أو فشل',

    //!--- create account -------
    'create_account_title': 'إنشاء حساب',
    'create_account_subtitle': 'أدخل المعلومات المطلوبة أدناه',
    'full_name_hint': 'الاسم الكامل',
    'full_name_required': 'الاسم الكامل مطلوب',
    'password_requirements':
        'يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل، حرف كبير، حرف صغير، رقم، ورمز خاص',
    'confirm_password_hint': 'تأكيد كلمة المرور',
    'confirm_password_required': 'تأكيد كلمة المرور مطلوب',
    'passwords_not_match': 'كلمتا المرور غير متطابقتين',
    'create_account_button': 'إنشاء الحساب',
    'by_continuing_you_agree': 'بالمتابعة، أنت توافق على ',
    'terms_conditions': 'الشروط والأحكام',
    'terms_and_conditions': 'الشروط والأحكام',
    'and_text': ' و ',
    'privacy_policy': 'سياسة الخصوصية',

    //!--- forget password ------- //
    'password_recavery': 'استعادة كلمة المرور',
    'Enter_your_email_address_and we_will_send_you_a_6-digit_verification_code':
        'أدخل بريدك الإلكتروني وسنرسل لك رمز تحقق مكون من 6 أرقام',
    'send_code': 'إرسال الرمز',
    'you_remamber_your_password': 'هل تتذكر كلمة المرور؟',
    'login': 'تسجيل الدخول',
    'we': 'نحن',
    'We sent a 6-digit verification code to ':
        'لقد أرسلنا رمز تحقق مكون من 6 أرقام إلى ',
    'enter the code along with your new password.':
        'أدخل الرمز مع كلمة المرور الجديدة.',
    'new_password_hint': 'كلمة المرور الجديدة',
    'confirm_new_password_hint': 'تأكيد كلمة المرور الجديدة',
    'save_passwoerd': 'حفظ كلمة المرور',
    'code_required': 'يرجى إدخال رمز التحقق',
    'resend_code': 'إعادة إرسال الرمز',
    'resend_after': 'لم يصلك الرمز؟اعادة الارسال بعد',
    "Didn't_receive_the_code?": "لم يصلك الرمز؟",

    //!--- home -------
    'city_homs': 'حمص',
    'city_damascus': 'دمشق',
    'city_aleppo': 'حلب',
    'city_lattakia': 'اللاذقية',
    'city_hama': 'حماة',
    'search_hint': 'ابحث عن أي شيء تريده...',
    'category_electronics': 'إلكترونيات',
    'category_jobs': 'وظائف',
    'category_cars': 'سيارات',
    'category_real_estate': 'عقارات',
    'best_deals_near_you': 'أفضل الصفقات القريبة منك',
    'newly_arrived': 'وصل حديثاً',
    'ads_count_suffix': ' إعلان',
    'product_nike_black_shoes': 'حذاء نايك اسود',
    'product_playstation_5': 'بلاي ستيشن5',
    'product_canon_camera': 'كاميرا كانون',
    'product_rolex_watch': 'ساعة Rolex',
    'select_governorate': 'اختر المحافظة',
    'no_ads_yet': 'لا توجد إعلانات حالياً',
    'retry': 'إعادة المحاولة',

    //!--- profile -------
    'profile_title': 'الملف الشخصي',
    'logout_button': 'تسجيل الخروج',
    'active_ads_label': 'إعلان نشط',
    'total_views': 'إجمالي المشاهدات',
    'sold_products': 'المنتجات المباعة',
    'my_current_ads': 'إعلاناتي الحالية',
    'view_all': 'عرض الكل',
    'show_less': 'عرض أقل',
    'ad_status_pending': 'قيد المراجعة',
    'ad_status_active': 'فعال',
    'ad_status_sold': 'مباع',
    'ad_status_rejected': 'مرفوض',
    'time_ago_today': 'اليوم',
    'time_ago_day': 'منذ يوم',
    'time_ago_days_prefix': 'منذ ',
    'time_ago_days_suffix': ' أيام',
    'personal_info': 'المعلومات الشخصية',
    'phone_number': 'رقم الهاتف',
    'not_added': 'غير مضاف',
    'preferences': 'التفضيلات',
    'notifications': 'الإشعارات',
    'customize_notifications': 'تخصيص الإشعارات',
    'appearance': 'المظهر',
    'language': 'اللغة',
    'dark_mode': 'الوضع الداكن',
    'security_and_privacy': 'الحماية والخصوصية',
    'usage_policy': 'سياسة الاستخدام',
    'account_settings': 'إعدادات الحساب',
    'delete_account': 'حذف الحساب',
    'member_since': 'عضو مميز منذ ',
    'change_profile_picture': 'تعديل صورة الملف الشخصي',
    'take_photo_camera': 'إلتقاط صورة من الكاميرا',
    'choose_photo_gallery': 'إختيار صورة من المعرض',
    'avatar_updated_successfully': 'تم تحديث صورة الملف الشخصي بنجاح',
    'edit_personal_info': 'تعديل المعلومات الشخصية',
    'profile_updated_successfully': 'تم تحديث المعلومات الشخصية بنجاح',
    'choose_language': 'اختر اللغة',
    'confirm_logout_title': 'تأكيد تسجيل الخروج',
    'confirm_logout_body':
        'هذا الإجراء سيؤدي إلى تسجيل خروجك فوراً من هذا الجهاز، لن تتمكن من الوصول إلى حسابك حتى تقوم بتسجيل الدخول مرة أخرى.\nلن يؤثر هذا على بقية أجهزتك التي سجلت فيها الدخول.',
    'confirm_delete_account_title': 'تأكيد حذف الحساب',
    'confirm_delete_account_body':
        'هذا الإجراء دائم ولا يمكن التراجع عنه سيتم حذف جميع بياناتك، بما في ذلك الإعلانات والرسائل ومعلومات ملفك الشخصي، بشكل نهائي. وسيتم تسجيل خروجك من جميع الأجهزة.',
    'notification_messages_title': 'الرسائل',
    'notification_messages_desc': 'استقبال إشعارات الرسائل الجديدة',
    'notification_ad_status_title': 'حالة الإعلانات',
    'notification_ad_status_desc': 'استقبال إشعارات حالة الإعلانات',
    'notification_marketing_title': 'العروض والتسويق',
    'notification_marketing_desc': 'استقبال إشعارات العروض والتسويق',
    'success_title': 'تم بنجاح',

    //!--- saved -------
    'saved_title': 'المحفوظات',

    'no_saved_ads': 'لا توجد إعلانات محفوظة',
    'phone_invalid': 'رقم الهاتف غير صالح',

    //!--- messages -------
    'messages_title': 'الرسائل',
    'search_conversation_hint': 'ابحث عن محادثة',

    //!--- add ad -------
    'add_ad_title': 'إضافة إعلان',

    //!--- camera -------
    'camera_error': 'تعذر تشغيل الكاميرا',

    //!--- bottom navigation -------
    'nav_home': 'الرئيسية',
    'nav_messages': 'الرسائل',
    'nav_add': '',
    'nav_saved': 'المحفوظات',
    'nav_profile': 'الملف الشخصي',

    //!--- errors / snackbar -------
    'error_title': 'خطأ',
    'please_verify_data': 'يرجى التحقق من البيانات المدخلة',
    'something_went_wrong': 'حدث خطأ ما',

    //!--- error screen -------
    'error_joke_message':
        'هذا ليس خطأ لأن المهندس لا يرتكب أخطاء، فلتر يحب فقط أن يمزح معك!',
    'see_joke_button': 'عرض النكتة',
    'joke_details_title': 'تفاصيل النكتة',
    'resend_the_code': 'إعادة إرسال الرمز',
};
}
