class ENLanguage {
  static Map<String, String> get map => {
    //!--- general -------
    '404_status_error_message': 'User not exist',
    '401_status_error_message': 'An authentication error occurred',
    '400_status_error_message': 'Bad request',
    '500_status_error_message': 'A server error occurred',
    '503_status_error_message': 'The service is temporarily unavailable',
    'call_unknown_error': 'An unknown error occurred',
    'search_any_think_you_want': 'Search for anything you want',
    'session_expired': 'Your session has expired, please log in again',

    'general_attention': 'Attention',
    'general_information': 'Information',
    'general_ok': 'OK',
    'general_yes': 'Yes',
    'general_no': 'No',
    'general_delete': 'Delete!!',
    'general_confirm_delete_message': 'Confirm delete data?',
    'general_field_required': 'Field required',
    'general_save': 'Save',
    'general_save_continue': 'Save and Continue',
    'general_edit': 'Edit',
    'general_cancel': 'Cancel',
    'general_confirm': 'Confirm',
    'general_add_new': 'Add New',
    'general_logout': 'Logout!!',
    'general_confirm_logout_message': 'Confirm Logout?',
    'general_confirm_cancel_message': 'Confirm cancellation',
    'general_all': 'All',
    'general_check_connection': 'Please check your internet connection',
    'general_open_settings': 'Open Settings',
    'general_active_gps':
        'The app requires location services to function properly. Please enable it in your device settings.',
    'general_active_location':
        'The app requires location permission to function properly. Please grant permission.',
    'general_permission_denied':
        'Location permission has been permanently denied. Please enable it in the app settings.',

    'login_button_text': 'Login',
    'arabic_language': 'Arabic',
    'english_language': 'English',
    'turkish_language': 'Turkish',

    //!--- auth / login -------
    'login_title': 'Login',
    'login_subtitle': 'Enter your email and password',
    'email_hint': 'Email',
    'email_required': 'Email is required',
    'email_invalid': 'Invalid email address',
    'password_hint': 'Password',
    'password_required': 'Password is required',
    'password_min_length': 'Password must be at least 6 characters',
    'remember_me': 'Remember me',
    'forgot_password': 'Forgot password?',
    'login_button': 'Login',
    'or_continue_with': 'Or continue with',
    'apple_button': 'Apple',
    'google_button': 'Google',
    'no_account': "Don't have an account?",
    'create_account': 'Create Account',
    'google_sign_in_cancelled': 'Sign-in was cancelled or failed',

    //!--- create account -------
    'create_account_title': 'Create Account',
    'create_account_subtitle': 'Enter the required information below',
    'full_name_hint': 'Full Name',
    'full_name_required': 'Full name is required',
    'password_requirements':
        'Password must contain at least 8 characters, one uppercase, one lowercase, one number, and one special character',
    'confirm_password_hint': 'Confirm Password',
    'confirm_password_required': 'Confirm password is required',
    'passwords_not_match': 'Passwords do not match',
    'create_account_button': 'Create Account',
    'by_continuing_you_agree': 'By continuing, you agree to ',
    'terms_conditions': 'Terms and Conditions',
    'terms_and_conditions': 'Terms and Conditions',
    'and_text': ' and ',
    'privacy_policy': 'Privacy Policy',

    //!--- forget password ------- //
    'password_recavery': 'Password Recovery',
    'Enter_your_email_address_and we_will_send_you_a_6-digit_verification_code':
        'Enter your email address and we will send you a 6-digit verification code',
    'send_code': 'Send Code',
    'you_remamber_your_password': 'You remember your password?',
    'login': 'Login',
    'we': 'we',
    'We sent a 6-digit verification code to ':
        'We sent a 6-digit verification code to ',
    'enter the code along with your new password.':
        'enter the code along with your new password.',
    'new_password_hint': 'New Password',
    'confirm_new_password_hint': 'Confirm New Password',
    'save_passwoerd': 'Save Password',
    'code_required': 'Please enter the verification code',
    'resend_the_code': 'Resend The Code',
    'resend_code': 'Resend Code',
    'resend_after': 'You can resend the code after',
    "Didn't_receive_the_code?": "Didn't receive the code?",

    //!--- home -------
    'city_homs': 'Homs',
    'city_damascus': 'Damascus',
    'city_aleppo': 'Aleppo',
    'city_lattakia': 'Latakia',
    'city_hama': 'Hama',
    'search_hint': 'Search for anything you want...',
    'category_electronics': 'Electronics',
    'category_jobs': 'Jobs',
    'category_cars': 'Cars',
    'category_real_estate': 'Real Estate',
    'best_deals_near_you': 'Best deals near you',
    'newly_arrived': 'Newly arrived',
    'ads_count_suffix': ' ads',
    'product_nike_black_shoes': 'Black Nike shoes',
    'product_playstation_5': 'PlayStation 5',
    'product_canon_camera': 'Canon camera',
    'product_rolex_watch': 'Rolex watch',
    'select_governorate': 'Select governorate',
    'no_ads_yet': 'No ads available right now',
    'retry': 'Retry',

    //!--- profile -------
    'profile_title': 'Profile',
    'logout_button': 'Logout',
    'active_ads_label': 'Active Ads',
    'total_views': 'Total Views',
    'sold_products': 'Sold Products',
    'my_current_ads': 'My Current Ads',
    'view_all': 'View All',
    'show_less': 'Show Less',
    'ad_status_pending': 'Under Review',
    'ad_status_active': 'Active',
    'ad_status_sold': 'Sold',
    'ad_status_rejected': 'Rejected',
    'time_ago_today': 'Today',
    'time_ago_day': '1 day ago',
    'time_ago_days_prefix': '',
    'time_ago_days_suffix': ' days ago',
    'personal_info': 'Personal Information',
    'phone_number': 'Phone Number',
    'not_added': 'Not added',
    'preferences': 'Preferences',
    'notifications': 'Notifications',
    'customize_notifications': 'Customize Notifications',
    'appearance': 'Appearance',
    'language': 'Language',
    'dark_mode': 'Dark Mode',
    'security_and_privacy': 'Security & Privacy',
    'usage_policy': 'Privacy Policy',
    'account_settings': 'Account Settings',
    'delete_account': 'Delete Account',
    'member_since': 'Member since ',
    'change_profile_picture': 'Edit Profile Picture',
    'take_photo_camera': 'Take photo from camera',
    'choose_photo_gallery': 'Choose photo from gallery',
    'avatar_updated_successfully': 'Profile picture updated successfully',
    'edit_personal_info': 'Edit Personal Information',
    'profile_updated_successfully': 'Personal information updated successfully',
    'choose_language': 'Choose Language',
    'confirm_logout_title': 'Confirm Logout',
    'confirm_logout_body':
        'This action will immediately log you out of this device. You will not be able to access your account until you log in again.\nThis will not affect your other logged-in devices.',
    'confirm_delete_account_title': 'Confirm Account Deletion',
    'confirm_delete_account_body':
        'This action is permanent and cannot be undone. All your data, including ads, messages, and profile information, will be permanently deleted, and you will be logged out of all devices.',
    'notification_messages_title': 'Messages',
    'notification_messages_desc': 'Receive notifications for new messages',
    'notification_ad_status_title': 'Ad Status',
    'notification_ad_status_desc': 'Receive notifications for ad status updates',
    'notification_marketing_title': 'Offers & Marketing',
    'notification_marketing_desc':
        'Receive notifications for offers and promotions',
    'success_title': 'Success',

    //!--- saved -------
    'saved_title': 'Saved',

    'no_saved_ads': 'No saved ads yet',
    'phone_invalid': 'Invalid phone number',

    //!--- messages -------
    'messages_title': 'Messages',
    'search_conversation_hint': 'Search conversations',

    //!--- add ad -------
    'add_ad_title': 'Add Ad',

    //!--- camera -------
    'camera_error': 'Failed to start camera',

    //!--- bottom navigation -------
    'nav_home': 'Home',
    'nav_messages': 'Messages',
    'nav_add': '',
    'nav_saved': 'Saved',
    'nav_profile': 'Profile',

    //!--- errors / snackbar -------
    'error_title': 'Error',
    'please_verify_data': 'Please verify the entered data',
    'something_went_wrong': 'Something went wrong',

    //!--- error screen -------
    'error_joke_message':
        "It is not an error because the engineer doesn't make mistakes, Flutter just likes to joke with you!",
    'see_joke_button': 'See the Joke',
    'joke_details_title': 'Joke Details',
  };
}
