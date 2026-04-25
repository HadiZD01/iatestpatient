import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @onboarding_title_1.
  ///
  /// In en, this message translates to:
  /// **'AI-Powered\nSymptom Checker'**
  String get onboarding_title_1;

  /// No description provided for @onboarding_desc_1.
  ///
  /// In en, this message translates to:
  /// **'Describe how you feel, and let our advanced AI analyze your symptoms for initial guidance.'**
  String get onboarding_desc_1;

  /// No description provided for @onboarding_title_2.
  ///
  /// In en, this message translates to:
  /// **'Keep Your Medical\nHistory Secure'**
  String get onboarding_title_2;

  /// No description provided for @onboarding_desc_2.
  ///
  /// In en, this message translates to:
  /// **'Access your previous diagnoses and health insights anytime, anywhere, stored securely.'**
  String get onboarding_desc_2;

  /// No description provided for @onboarding_title_3.
  ///
  /// In en, this message translates to:
  /// **'Connect with\nProfessionals'**
  String get onboarding_title_3;

  /// No description provided for @onboarding_desc_3.
  ///
  /// In en, this message translates to:
  /// **'Find nearby doctors and specialists based on your AI-guided analysis for further care.'**
  String get onboarding_desc_3;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @login_welcome_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome\nBack!'**
  String get login_welcome_title;

  /// No description provided for @login_welcome_desc.
  ///
  /// In en, this message translates to:
  /// **'Login to continue your health journey with our AI assistant.'**
  String get login_welcome_desc;

  /// No description provided for @email_hint.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email_hint;

  /// No description provided for @password_hint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password_hint;

  /// No description provided for @forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgot_password;

  /// No description provided for @login_button.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_button;

  /// No description provided for @dont_have_account.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dont_have_account;

  /// No description provided for @sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up;

  /// No description provided for @continue_button.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_button;

  /// No description provided for @chooseLanguageEn.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Language'**
  String get chooseLanguageEn;

  /// No description provided for @choseBestLanguage.
  ///
  /// In en, this message translates to:
  /// **'Chose The Best Language For You'**
  String get choseBestLanguage;

  /// No description provided for @signup_title.
  ///
  /// In en, this message translates to:
  /// **'Join Our\nHealthcare Community'**
  String get signup_title;

  /// No description provided for @signup_desc.
  ///
  /// In en, this message translates to:
  /// **'Create an account to track your health and get AI-powered insights.'**
  String get signup_desc;

  /// No description provided for @full_name.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get full_name;

  /// No description provided for @phone_number.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone_number;

  /// No description provided for @create_account.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get create_account;

  /// No description provided for @terms_agree.
  ///
  /// In en, this message translates to:
  /// **'By signing up, you agree to our '**
  String get terms_agree;

  /// No description provided for @terms_service.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get terms_service;

  /// No description provided for @home_hello.
  ///
  /// In en, this message translates to:
  /// **'Hello,'**
  String get home_hello;

  /// No description provided for @home_check_status.
  ///
  /// In en, this message translates to:
  /// **'Check your health status'**
  String get home_check_status;

  /// No description provided for @home_how_feeling.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling\ntoday?'**
  String get home_how_feeling;

  /// No description provided for @home_start_checkup.
  ///
  /// In en, this message translates to:
  /// **'Start AI Checkup'**
  String get home_start_checkup;

  /// No description provided for @home_recent_diagnoses.
  ///
  /// In en, this message translates to:
  /// **'Recent Diagnoses'**
  String get home_recent_diagnoses;

  /// No description provided for @home_health_tips.
  ///
  /// In en, this message translates to:
  /// **'Health Tips'**
  String get home_health_tips;

  /// No description provided for @home_see_all.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get home_see_all;

  /// No description provided for @home_tip_water.
  ///
  /// In en, this message translates to:
  /// **'Drinking enough water daily can improve your skin and energy levels.'**
  String get home_tip_water;

  /// No description provided for @symptoms_title.
  ///
  /// In en, this message translates to:
  /// **'Select Symptoms'**
  String get symptoms_title;

  /// No description provided for @search_symptoms.
  ///
  /// In en, this message translates to:
  /// **'Search for a symptom...'**
  String get search_symptoms;

  /// No description provided for @analyze_selected.
  ///
  /// In en, this message translates to:
  /// **'Analyze Selected'**
  String get analyze_selected;

  /// No description provided for @loading_data.
  ///
  /// In en, this message translates to:
  /// **'Loading symptoms...'**
  String get loading_data;

  /// No description provided for @loading_desc.
  ///
  /// In en, this message translates to:
  /// **'Please wait, our AI is analyzing your symptoms to provide the most accurate result.'**
  String get loading_desc;

  /// No description provided for @loading_step1.
  ///
  /// In en, this message translates to:
  /// **'Gathering selected symptoms...'**
  String get loading_step1;

  /// No description provided for @loading_step2.
  ///
  /// In en, this message translates to:
  /// **'Connecting to AI Medical Server...'**
  String get loading_step2;

  /// No description provided for @loading_step3.
  ///
  /// In en, this message translates to:
  /// **'Processing through Neural Network...'**
  String get loading_step3;

  /// No description provided for @loading_step4.
  ///
  /// In en, this message translates to:
  /// **'Finalizing your diagnosis...'**
  String get loading_step4;

  /// No description provided for @skip_test.
  ///
  /// In en, this message translates to:
  /// **'Skip Loading For test'**
  String get skip_test;

  /// No description provided for @result_title.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis Results'**
  String get result_title;

  /// No description provided for @predicted_condition.
  ///
  /// In en, this message translates to:
  /// **'Predicted Condition:'**
  String get predicted_condition;

  /// No description provided for @ai_confidence.
  ///
  /// In en, this message translates to:
  /// **'AI Confidence: {score}%'**
  String ai_confidence(String score);

  /// No description provided for @medical_advice_title.
  ///
  /// In en, this message translates to:
  /// **'Medical Advice:'**
  String get medical_advice_title;

  /// No description provided for @medical_advice_content.
  ///
  /// In en, this message translates to:
  /// **'Based on the symptoms provided, the AI predicts this condition. Please consult a professional doctor for a formal diagnosis and treatment plan. Avoid self-medication.'**
  String get medical_advice_content;

  /// No description provided for @disclaimer_note.
  ///
  /// In en, this message translates to:
  /// **'Note: This diagnosis was generated by AI and is not a substitute for professional medical advice.'**
  String get disclaimer_note;

  /// No description provided for @find_doctors.
  ///
  /// In en, this message translates to:
  /// **'Find Doctors'**
  String get find_doctors;

  /// No description provided for @history_title.
  ///
  /// In en, this message translates to:
  /// **'Medical History'**
  String get history_title;

  /// No description provided for @match_label.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get match_label;

  /// No description provided for @fungal_infection.
  ///
  /// In en, this message translates to:
  /// **'Fungal Infection'**
  String get fungal_infection;

  /// No description provided for @allergy.
  ///
  /// In en, this message translates to:
  /// **'Allergy'**
  String get allergy;

  /// No description provided for @gerd.
  ///
  /// In en, this message translates to:
  /// **'GERD'**
  String get gerd;

  /// No description provided for @chronic_cholestasis.
  ///
  /// In en, this message translates to:
  /// **'Chronic Cholestasis'**
  String get chronic_cholestasis;

  /// No description provided for @drug_reaction.
  ///
  /// In en, this message translates to:
  /// **'Drug Reaction'**
  String get drug_reaction;

  /// No description provided for @peptic_ulcer_diseae.
  ///
  /// In en, this message translates to:
  /// **'Peptic Ulcer Disease'**
  String get peptic_ulcer_diseae;

  /// No description provided for @aids.
  ///
  /// In en, this message translates to:
  /// **'AIDS'**
  String get aids;

  /// No description provided for @diabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get diabetes;

  /// No description provided for @gastroenteritis.
  ///
  /// In en, this message translates to:
  /// **'Gastroenteritis'**
  String get gastroenteritis;

  /// No description provided for @bronchial_asthma.
  ///
  /// In en, this message translates to:
  /// **'Bronchial Asthma'**
  String get bronchial_asthma;

  /// No description provided for @hypertension.
  ///
  /// In en, this message translates to:
  /// **'Hypertension'**
  String get hypertension;

  /// No description provided for @migraine.
  ///
  /// In en, this message translates to:
  /// **'Migraine'**
  String get migraine;

  /// No description provided for @cervical_spondylosis.
  ///
  /// In en, this message translates to:
  /// **'Cervical Spondylosis'**
  String get cervical_spondylosis;

  /// No description provided for @paralysis_brain_hemorrhage.
  ///
  /// In en, this message translates to:
  /// **'Paralysis (Brain Hemorrhage)'**
  String get paralysis_brain_hemorrhage;

  /// No description provided for @jaundice.
  ///
  /// In en, this message translates to:
  /// **'Jaundice'**
  String get jaundice;

  /// No description provided for @malaria.
  ///
  /// In en, this message translates to:
  /// **'Malaria'**
  String get malaria;

  /// No description provided for @chicken_pox.
  ///
  /// In en, this message translates to:
  /// **'Chicken Pox'**
  String get chicken_pox;

  /// No description provided for @dengue.
  ///
  /// In en, this message translates to:
  /// **'Dengue'**
  String get dengue;

  /// No description provided for @typhoid.
  ///
  /// In en, this message translates to:
  /// **'Typhoid'**
  String get typhoid;

  /// No description provided for @hepatitis_a.
  ///
  /// In en, this message translates to:
  /// **'Hepatitis A'**
  String get hepatitis_a;

  /// No description provided for @hepatitis_b.
  ///
  /// In en, this message translates to:
  /// **'Hepatitis B'**
  String get hepatitis_b;

  /// No description provided for @hepatitis_c.
  ///
  /// In en, this message translates to:
  /// **'Hepatitis C'**
  String get hepatitis_c;

  /// No description provided for @hepatitis_d.
  ///
  /// In en, this message translates to:
  /// **'Hepatitis D'**
  String get hepatitis_d;

  /// No description provided for @hepatitis_e.
  ///
  /// In en, this message translates to:
  /// **'Hepatitis E'**
  String get hepatitis_e;

  /// No description provided for @alcoholic_hepatitis.
  ///
  /// In en, this message translates to:
  /// **'Alcoholic Hepatitis'**
  String get alcoholic_hepatitis;

  /// No description provided for @tuberculosis.
  ///
  /// In en, this message translates to:
  /// **'Tuberculosis'**
  String get tuberculosis;

  /// No description provided for @common_cold.
  ///
  /// In en, this message translates to:
  /// **'Common Cold'**
  String get common_cold;

  /// No description provided for @pneumonia.
  ///
  /// In en, this message translates to:
  /// **'Pneumonia'**
  String get pneumonia;

  /// No description provided for @hemorrhoids.
  ///
  /// In en, this message translates to:
  /// **'Hemorrhoids'**
  String get hemorrhoids;

  /// No description provided for @heart_attack.
  ///
  /// In en, this message translates to:
  /// **'Heart Attack'**
  String get heart_attack;

  /// No description provided for @varicose_veins.
  ///
  /// In en, this message translates to:
  /// **'Varicose Veins'**
  String get varicose_veins;

  /// No description provided for @hypothyroidism.
  ///
  /// In en, this message translates to:
  /// **'Hypothyroidism'**
  String get hypothyroidism;

  /// No description provided for @hyperthyroidism.
  ///
  /// In en, this message translates to:
  /// **'Hyperthyroidism'**
  String get hyperthyroidism;

  /// No description provided for @hypoglycemia.
  ///
  /// In en, this message translates to:
  /// **'Hypoglycemia'**
  String get hypoglycemia;

  /// No description provided for @osteoarthristis.
  ///
  /// In en, this message translates to:
  /// **'Osteoarthritis'**
  String get osteoarthristis;

  /// No description provided for @arthritis.
  ///
  /// In en, this message translates to:
  /// **'Arthritis'**
  String get arthritis;

  /// No description provided for @vertigo.
  ///
  /// In en, this message translates to:
  /// **'Vertigo'**
  String get vertigo;

  /// No description provided for @acne.
  ///
  /// In en, this message translates to:
  /// **'Acne'**
  String get acne;

  /// No description provided for @urinary_tract_infection.
  ///
  /// In en, this message translates to:
  /// **'Urinary Tract Infection'**
  String get urinary_tract_infection;

  /// No description provided for @psoriasis.
  ///
  /// In en, this message translates to:
  /// **'Psoriasis'**
  String get psoriasis;

  /// No description provided for @impetigo.
  ///
  /// In en, this message translates to:
  /// **'Impetigo'**
  String get impetigo;

  /// No description provided for @help_center.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get help_center;

  /// No description provided for @contact_us.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contact_us;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'FAQs'**
  String get faqs;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hi;

  /// No description provided for @how_can_we_help.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get how_can_we_help;

  /// No description provided for @support_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Our team is always available to answer your medical and technical inquiries.'**
  String get support_subtitle;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @faq_q1.
  ///
  /// In en, this message translates to:
  /// **'How does AI diagnosis work?'**
  String get faq_q1;

  /// No description provided for @faq_a1.
  ///
  /// In en, this message translates to:
  /// **'Our app uses a TFLite model trained on thousands of medical cases to analyze symptoms accurately.'**
  String get faq_a1;

  /// No description provided for @faq_q2.
  ///
  /// In en, this message translates to:
  /// **'Is my health data safe?'**
  String get faq_q2;

  /// No description provided for @faq_a2.
  ///
  /// In en, this message translates to:
  /// **'Absolutely, all data is encrypted and never shared with third parties.'**
  String get faq_a2;

  /// No description provided for @faq_q3.
  ///
  /// In en, this message translates to:
  /// **'How can I update my profile?'**
  String get faq_q3;

  /// No description provided for @faq_a3.
  ///
  /// In en, this message translates to:
  /// **'Go to the settings screen and select \'Edit Profile\'.'**
  String get faq_a3;

  /// No description provided for @smart_diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Smart Diagnosis'**
  String get smart_diagnosis;

  /// No description provided for @your_private_space.
  ///
  /// In en, this message translates to:
  /// **'Your Private Space'**
  String get your_private_space;

  /// No description provided for @describe_symptoms_hint.
  ///
  /// In en, this message translates to:
  /// **'Tell us how you feel... e.g., \'I have a throbbing headache on the left side for two hours\''**
  String get describe_symptoms_hint;

  /// No description provided for @quick_tip_desc.
  ///
  /// In en, this message translates to:
  /// **'Tip: The more accurate your description, the better the AI results.'**
  String get quick_tip_desc;

  /// No description provided for @start_smart_analysis.
  ///
  /// In en, this message translates to:
  /// **'Start Smart Analysis'**
  String get start_smart_analysis;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @personal_information.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personal_information;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @change_language.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get change_language;

  /// No description provided for @select_language.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get select_language;

  /// No description provided for @possible_diagnoses.
  ///
  /// In en, this message translates to:
  /// **'Possible Diagnoses'**
  String get possible_diagnoses;

  /// No description provided for @next_steps.
  ///
  /// In en, this message translates to:
  /// **'Next Steps'**
  String get next_steps;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @years_old.
  ///
  /// In en, this message translates to:
  /// **'Years Old'**
  String get years_old;

  /// No description provided for @edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get edit_profile;

  /// No description provided for @bloodType.
  ///
  /// In en, this message translates to:
  /// **'Blood Type'**
  String get bloodType;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get years;

  /// No description provided for @save_changes.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get save_changes;

  /// No description provided for @profile_updated_success.
  ///
  /// In en, this message translates to:
  /// **'Profile Updated Successfully'**
  String get profile_updated_success;

  /// No description provided for @error_occurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred, please try again'**
  String get error_occurred;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
