class TRLanguage {
  static Map<String, String> get map => {
    //!--- general -------
    '404_status_error_message': 'Kullanıcı mevcut değil',
    '401_status_error_message': 'Bir kimlik doğrulama hatası oluştu',
    '400_status_error_message': 'Geçersiz istek',
    '500_status_error_message': 'Bir sunucu hatası oluştu',
    '503_status_error_message': 'Hizmet geçici olarak kullanılamıyor',
    'call_unknown_error': 'Bilinmeyen bir hata oluştu',
    'search_any_think_you_want': 'İstediğin her şeyi ara',
    'session_expired': 'Oturumunuz sona erdi, lütfen tekrar giriş yapın',

    'general_attention': 'Dikkat',
    'general_information': 'Bilgi',
    'general_ok': 'Tamam',
    'general_yes': 'Evet',
    'general_no': 'Hayır',
    'general_delete': 'Sil!!',
    'general_confirm_delete_message': 'Veriyi silmeyi onaylıyor musunuz?',
    'general_field_required': 'Alan zorunludur',
    'general_save': 'Kaydet',
    'general_save_continue': 'Kaydet ve Devam Et',
    'general_edit': 'Düzenle',
    'general_cancel': 'İptal',
    'general_confirm': 'Onayla',
    'general_add_new': 'Yeni Ekle',
    'general_logout': 'Çıkış Yap!!',
    'general_confirm_logout_message': 'Çıkış yapmayı onaylıyor musunuz?',
    'general_confirm_cancel_message': 'İptal işlemini onaylayın',
    'general_all': 'Tümü',
    'general_check_connection': 'Lütfen internet bağlantınızı kontrol edin',
    'general_open_settings': 'Ayarları Aç',
    'general_active_gps':
        'Uygulamanın düzgün çalışması için konum servisleri gereklidir. Lütfen cihaz ayarlarından etkinleştirin.',
    'general_active_location':
        'Uygulamanın düzgün çalışması için konum izni gereklidir. Lütfen izin verin.',
    'general_permission_denied':
        'Konum izni kalıcı olarak reddedildi. Lütfen uygulama ayarlarından etkinleştirin.',

    'login_button_text': 'Giriş Yap',
    'arabic_language': 'Arapça',
    'english_language': 'İngilizce',
    'turkish_language': 'Türkçe',

    //!--- auth / login -------
    'login_title': 'Giriş Yap',
    'login_subtitle': 'E-posta ve şifrenizi girin',
    'email_hint': 'E-posta',
    'email_required': 'E-posta gerekli',
    'email_invalid': 'Geçersiz e-posta adresi',
    'password_hint': 'Şifre',
    'password_required': 'Şifre gerekli',
    'password_min_length': 'Şifre en az 6 karakter olmalıdır',
    'remember_me': 'Beni hatırla',
    'forgot_password': 'Şifremi unuttum?',
    'login_button': 'Giriş Yap',
    'or_continue_with': 'Veya şununla devam et',
    'apple_button': 'Apple',
    'google_button': 'Google',
    'no_account': 'Hesabınız yok mu?',
    'create_account': 'Hesap Oluştur',
    'google_sign_in_cancelled': 'Giriş iptal edildi veya başarısız oldu',

    //!--- create account -------
    'create_account_title': 'Hesap Oluştur',
    'create_account_subtitle': 'Aşağıdaki gerekli bilgileri girin',
    'full_name_hint': 'Ad Soyad',
    'full_name_required': 'Ad soyad gerekli',
    'password_requirements':
        'Şifre en az 8 karakter, bir büyük harf, bir küçük harf, bir rakam ve bir özel karakter içermelidir',
    'confirm_password_hint': 'Şifreyi Onayla',
    'confirm_password_required': 'Şifre onayı gerekli',
    'passwords_not_match': 'Şifreler eşleşmiyor',
    'create_account_button': 'Hesap Oluştur',
    'by_continuing_you_agree': 'Devam ederek, ',
    'terms_conditions': 'Kullanım Şartları',
    'terms_and_conditions': 'Kullanım Şartları',
    'and_text': ' ve ',
    'privacy_policy': 'Gizlilik Politikası',

    //!--- forget password ------- //
    'password_recavery': 'Şifre Kurtarma',
    'Enter_your_email_address_and we_will_send_you_a_6-digit_verification_code':
        'E-posta adresinizi girin, size 6 haneli bir doğrulama kodu göndereceğiz',
    'send_code': 'Kod Gönder',
    'you_remamber_your_password': 'Şifrenizi hatırlıyor musunuz?',
    'login': 'Giriş Yap',
    'we': 'biz',
    'We sent a 6-digit verification code to ':
        'Size 6 haneli bir doğrulama kodu gönderdik: ',
    'enter the code along with your new password.':
        'yeni şifrenizle birlikte kodu girin.',
    'new_password_hint': 'Yeni Şifre',
    'confirm_new_password_hint': 'Yeni Şifreyi Onayla',
    'save_passwoerd': 'Şifreyi Kaydet',
    'code_required': 'Lütfen doğrulama kodunu girin',
    'resend_code': 'Kodu Tekrar Gönder',
    "Didn't_receive_the_code?": "Kod size ulaşmadı mı?",
    'resend_after': 'Kodu tekrar gönderebilirsiniz',

    //!--- home -------
    'city_homs': 'Homs',
    'city_damascus': 'Dimaşk',
    'city_aleppo': 'Halep',
    'city_lattakia': 'Lazkiye',
    'city_hama': 'Hama',
    'search_hint': 'İstediğiniz her şeyi arayın...',
    'category_electronics': 'Elektronik',
    'category_jobs': 'İşler',
    'category_cars': 'Araçlar',
    'category_real_estate': 'Emlak',
    'best_deals_near_you': 'Sana yakın en iyi fırsatlar',
    'newly_arrived': 'Yeni gelenler',
    'ads_count_suffix': ' ilan',
    'product_nike_black_shoes': 'Siyah Nike ayakkabı',
    'product_playstation_5': 'PlayStation 5',
    'product_canon_camera': 'Canon kamera',
    'product_rolex_watch': 'Rolex saat',
    'select_governorate': 'İl seçin',
    'no_ads_yet': 'Şu anda ilan yok',
    'retry': 'Tekrar dene',

    //!--- profile -------
    'profile_title': 'Profil',
    'logout_button': 'Çıkış Yap',
    'active_ads_label': 'Aktif İlan',
    'total_views': 'Toplam Görüntülenme',
    'sold_products': 'Satılan Ürünler',
    'my_current_ads': 'Mevcut İlanlarım',
    'view_all': 'Tümünü Gör',
    'show_less': 'Daha Az',
    'ad_status_pending': 'İncelemede',
    'ad_status_active': 'Aktif',
    'ad_status_sold': 'Satıldı',
    'ad_status_rejected': 'Reddedildi',
    'time_ago_today': 'Bugün',
    'time_ago_day': '1 gün önce',
    'time_ago_days_prefix': '',
    'time_ago_days_suffix': ' gün önce',
    'personal_info': 'Kişisel Bilgiler',
    'phone_number': 'Telefon Numarası',
    'not_added': 'Eklenmedi',
    'preferences': 'Tercihler',
    'notifications': 'Bildirimler',
    'customize_notifications': 'Bildirimleri Özelleştir',
    'appearance': 'Görünüm',
    'language': 'Dil',
    'dark_mode': 'Karanlık Mod',
    'security_and_privacy': 'Güvenlik ve Gizlilik',
    'usage_policy': 'Kullanım Politikası',
    'account_settings': 'Hesap Ayarları',
    'delete_account': 'Hesabı Sil',
    'member_since': 'Üyelik tarihi ',
    'change_profile_picture': 'Profil Fotoğrafını Düzenle',
    'take_photo_camera': 'Kameradan fotoğraf çek',
    'choose_photo_gallery': 'Galeriden fotoğraf seç',
    'avatar_updated_successfully': 'Profil fotoğrafı başarıyla güncellendi',
    'edit_personal_info': 'Kişisel Bilgileri Düzenle',
    'profile_updated_successfully': 'Kişisel bilgiler başarıyla güncellendi',
    'choose_language': 'Dil Seçin',
    'confirm_logout_title': 'Çıkış Onayı',
    'confirm_logout_body':
        'Bu işlem sizi bu cihazdan hemen çıkaracaktır. Tekrar giriş yapana kadar hesabınıza erişemezsiniz.\nBu durum giriş yaptığınız diğer cihazları etkilemez.',
    'confirm_delete_account_title': 'Hesap Silme Onayı',
    'confirm_delete_account_body':
        'Bu işlem kalıcıdır ve geri alınamaz. İlanlar, mesajlar ve profil bilgileriniz dahil tüm verileriniz kalıcı olarak silinecek ve tüm cihazlardan çıkış yapılacaktır.',
    'notification_messages_title': 'Mesajlar',
    'notification_messages_desc': 'Yeni mesaj bildirimlerini al',
    'notification_ad_status_title': 'İlan Durumu',
    'notification_ad_status_desc': 'İlan durumu bildirimlerini al',
    'notification_marketing_title': 'Kampanya ve Pazarlama',
    'notification_marketing_desc': 'Kampanya ve pazarlama bildirimlerini al',
    'success_title': 'Başarılı',

    //!--- saved -------
    'saved_title': 'Kayıtlı',

    'no_saved_ads': 'Henüz kayıtlı ilan yok',
    'phone_invalid': 'Geçersiz telefon numarası',

    //!--- messages -------
    'messages_title': 'Mesajlar',
    'search_conversation_hint': 'Sohbet ara',

    //!--- add ad -------
    'add_ad_title': 'İlan Ekle',

    //!--- camera -------
    'camera_error': 'Kamera başlatılamadı',

    //!--- bottom navigation -------
    'nav_home': 'Ana Sayfa',
    'nav_messages': 'Mesajlar',
    'nav_add': '',
    'nav_saved': 'Kayıtlı',
    'nav_profile': 'Profil',

    //!--- errors / snackbar -------
    'error_title': 'Hata',
    'please_verify_data': 'Lütfen girilen verileri doğrulayın',
    'something_went_wrong': 'Bir hata oluştu',

    //!--- error screen -------
    'error_joke_message':
        'Bu bir hata değil çünkü mühendis hata yapmaz, Flutter sadece sizinle şaka yapmayı sever!',
    'see_joke_button': 'Şakayı Gör',
    'joke_details_title': 'Şaka Detayları',
    'resend_the_code': 'Kodu tekrar gönder',
};
}
