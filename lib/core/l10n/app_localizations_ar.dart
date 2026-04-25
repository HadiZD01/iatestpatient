// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get onboarding_title_1 => 'فاحص الأعراض\nبالذكاء الاصطناعي';

  @override
  String get onboarding_desc_1 =>
      'صف ما تشعر به، ودع ذكاءنا الاصطناعي المتقدم يحلل أعراضك للحصول على توجيه أولي.';

  @override
  String get onboarding_title_2 => 'حافظ على سجلك\nالطبي آمناً';

  @override
  String get onboarding_desc_2 =>
      'قم بالوصول إلى تشخيصاتك السابقة ورؤاك الصحية في أي وقت ومن أي مكان، مخزنة بأمان.';

  @override
  String get onboarding_title_3 => 'تواصل مع\nالمتخصصين';

  @override
  String get onboarding_desc_3 =>
      'اعثر على الأطباء والمتخصصين القريبين بناءً على تحليلك الموجه بالذكاء الاصطناعي لمزيد من الرعاية.';

  @override
  String get get_started => 'ابدأ الآن';

  @override
  String get next => 'التالي';

  @override
  String get skip => 'تخطي';

  @override
  String get login_welcome_title => 'مرحباً بعودتك!';

  @override
  String get login_welcome_desc =>
      'سجل الدخول لمواصلة رحلتك الصحية مع مساعدنا الذكي.';

  @override
  String get email_hint => 'البريد الإلكتروني';

  @override
  String get password_hint => 'كلمة المرور';

  @override
  String get forgot_password => 'هل نسيت كلمة المرور؟';

  @override
  String get login_button => 'تسجيل الدخول';

  @override
  String get dont_have_account => 'ليس لديك حساب؟';

  @override
  String get sign_up => 'إنشاء حساب';

  @override
  String get continue_button => 'استمرار';

  @override
  String get chooseLanguageEn => 'اختر لغتك';

  @override
  String get choseBestLanguage => 'اختر اللغة المفضلة لديك';

  @override
  String get signup_title => 'انضم إلى مجتمعنا\nالرعاية الصحية';

  @override
  String get signup_desc =>
      'أنشئ حساباً لتتبع صحتك والحصول على تقارير مدعومة بالذكاء الاصطناعي.';

  @override
  String get full_name => 'الاسم الكامل';

  @override
  String get phone_number => 'رقم الهاتف';

  @override
  String get create_account => 'إنشاء حساب';

  @override
  String get terms_agree => 'بالتسجيل، أنت توافق على ';

  @override
  String get terms_service => 'شروط الخدمة';

  @override
  String get home_hello => 'مرحباً بك!';

  @override
  String get home_check_status => 'تحقق من حالتك الصحية';

  @override
  String get home_how_feeling => 'كيف تشعر\nاليوم؟';

  @override
  String get home_start_checkup => 'ابدأ الفحص الذكي';

  @override
  String get home_recent_diagnoses => 'الفحوصات الأخيرة';

  @override
  String get home_health_tips => 'نصائح صحية';

  @override
  String get home_see_all => 'عرض الكل';

  @override
  String get home_tip_water =>
      'شرب كمية كافية من الماء يومياً يحسن بشرتك ومستويات طاقتك.';

  @override
  String get symptoms_title => 'اختر الأعراض';

  @override
  String get search_symptoms => 'بحث عن عرض مرضي...';

  @override
  String get analyze_selected => 'تحليل الأعراض المختارة';

  @override
  String get loading_data => 'جاري تحميل البيانات...';

  @override
  String get loading_desc =>
      'يرجى الانتظار، يقوم ذكاؤنا الاصطناعي بتحليل أعراضك لتقديم النتيجة الأكثر دقة.';

  @override
  String get loading_step1 => 'تجميع الأعراض المختارة...';

  @override
  String get loading_step2 => 'الاتصال بخادم الطبيب الذكي...';

  @override
  String get loading_step3 => 'المعالجة عبر الشبكة العصبية...';

  @override
  String get loading_step4 => 'إعداد التشخيص النهائي...';

  @override
  String get skip_test => 'تخطي التحميل (للتجربة)';

  @override
  String get result_title => 'نتائج التشخيص';

  @override
  String get predicted_condition => 'الحالة المتوقعة:';

  @override
  String ai_confidence(String score) {
    return 'دقة الذكاء الاصطناعي: $score%';
  }

  @override
  String get medical_advice_title => 'نصيحة طبية:';

  @override
  String get medical_advice_content =>
      'بناءً على الأعراض المقدمة، يتوقع الذكاء الاصطناعي هذه الحالة. يرجى استشارة طبيب متخصص للحصول على تشخيص رسمي وخطة علاج. تجنب التشخيص الذاتي.';

  @override
  String get disclaimer_note =>
      'ملاحظة: هذا التشخيص تم بواسطة ذكاء اصطناعي ولا يغني عن استشارة الطبيب المختص.';

  @override
  String get find_doctors => 'البحث عن أطباء';

  @override
  String get history_title => 'سجل الفحوصات';

  @override
  String get match_label => 'تطابق';

  @override
  String get fungal_infection => 'عدوى فطرية';

  @override
  String get allergy => 'حساسية';

  @override
  String get gerd => 'ارتجاع المريء';

  @override
  String get chronic_cholestasis => 'ركود صفراوي مزمن';

  @override
  String get drug_reaction => 'رد فعل دوائي';

  @override
  String get peptic_ulcer_diseae => 'قرحة هضمية';

  @override
  String get aids => 'نقص المناعة المكتسبة (إيدز)';

  @override
  String get diabetes => 'مرض السكري';

  @override
  String get gastroenteritis => 'التهاب المعدة والأمعاء';

  @override
  String get bronchial_asthma => 'الربو الشعبي';

  @override
  String get hypertension => 'ارتفاع ضغط الدم';

  @override
  String get migraine => 'الصداع النصفي';

  @override
  String get cervical_spondylosis => 'داء الفقار الرقبي';

  @override
  String get paralysis_brain_hemorrhage => 'شلل (نزيف دماغي)';

  @override
  String get jaundice => 'اليرقان (بوصفير)';

  @override
  String get malaria => 'ملاريا';

  @override
  String get chicken_pox => 'جدري الماء';

  @override
  String get dengue => 'حمى الضنك';

  @override
  String get typhoid => 'حمى التيفوئيد';

  @override
  String get hepatitis_a => 'التهاب الكبد (أ)';

  @override
  String get hepatitis_b => 'التهاب الكبد (ب)';

  @override
  String get hepatitis_c => 'التهاب الكبد (ج)';

  @override
  String get hepatitis_d => 'التهاب الكبد (د)';

  @override
  String get hepatitis_e => 'التهاب الكبد (هـ)';

  @override
  String get alcoholic_hepatitis => 'التهاب الكبد الكحولي';

  @override
  String get tuberculosis => 'السل';

  @override
  String get common_cold => 'الزكام / نزلات البرد';

  @override
  String get pneumonia => 'التهاب رئوي';

  @override
  String get hemorrhoids => 'بواسير';

  @override
  String get heart_attack => 'نوبة قلبية';

  @override
  String get varicose_veins => 'دوالي الأوردة';

  @override
  String get hypothyroidism => 'قصور الغدة الدرقية';

  @override
  String get hyperthyroidism => 'فرط نشاط الغدة الدرقية';

  @override
  String get hypoglycemia => 'انخفاض سكر الدم';

  @override
  String get osteoarthristis => 'الفصال العظمي';

  @override
  String get arthritis => 'التهاب المفاصل';

  @override
  String get vertigo => 'دوار الوضعية الانتيابي';

  @override
  String get acne => 'حب الشباب';

  @override
  String get urinary_tract_infection => 'التهاب المسالك البولية';

  @override
  String get psoriasis => 'الصدفية';

  @override
  String get impetigo => 'القوباء';

  @override
  String get help_center => 'مركز المساعدة والدعم';

  @override
  String get contact_us => 'تواصل معنا';

  @override
  String get faqs => 'الأسئلة الشائعة';

  @override
  String get hi => 'مرحباً';

  @override
  String get how_can_we_help => 'كيف يمكننا مساعدتك؟';

  @override
  String get support_subtitle =>
      'فريقنا متاح دائماً للإجابة على استفساراتك الطبية والتقنية.';

  @override
  String get chat => 'المحادثة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get call => 'اتصال';

  @override
  String get faq_q1 => 'كيف يعمل التشخيص بالذكاء الاصطناعي؟';

  @override
  String get faq_a1 =>
      'يعتمد تطبيقنا على نموذج TFLite مدرب على آلاف الحالات الطبية لتحليل الأعراض بدقة.';

  @override
  String get faq_q2 => 'هل بياناتي الصحية آمنة؟';

  @override
  String get faq_a2 =>
      'بكل تأكيد، يتم تشفير كافة البيانات ولا يتم مشاركتها مع أي طرف ثالث.';

  @override
  String get faq_q3 => 'كيف يمكنني تحديث ملفي الشخصي؟';

  @override
  String get faq_a3 =>
      'من خلال التوجه لشاشة الإعدادات ثم اختيار \'تعديل الملف الشخصي\'.';

  @override
  String get smart_diagnosis => 'تشخيص ذكي';

  @override
  String get your_private_space => 'مساحتك الخاصة';

  @override
  String get describe_symptoms_hint =>
      'أخبرنا بما تشعر به... مثلاً: \'أعاني من صداع نابض في الجانب الأيسر منذ ساعتين\'';

  @override
  String get quick_tip_desc =>
      'نصيحة: كلما كان وصفك دقيقاً، كانت نتائج الذكاء الاصطناعي أفضل.';

  @override
  String get start_smart_analysis => 'بدء التحليل الذكي';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get personal_information => 'المعلومات الشخصية';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get change_language => 'لغة التطبيق';

  @override
  String get select_language => 'اختر اللغة';

  @override
  String get possible_diagnoses => 'التشخيصات المحتملة';

  @override
  String get next_steps => 'الخطوات القادمة';

  @override
  String get age => 'العمر';

  @override
  String get years_old => 'سنة';

  @override
  String get edit_profile => 'تعديل الملف الشخصي';

  @override
  String get bloodType => 'فصيلة الدم';

  @override
  String get years => 'سنة';

  @override
  String get save_changes => 'حفظ التغييرات';

  @override
  String get profile_updated_success => 'تم تحديث البيانات بنجاح';

  @override
  String get error_occurred => 'حدث خطأ ما، يرجى المحاولة مرة أخرى';
}
