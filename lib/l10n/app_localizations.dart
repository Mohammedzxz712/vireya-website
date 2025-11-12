import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
  _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'VIREYA',
      'tagline': 'Intelligence that cares for your health',
      'home': 'Home',
      'about': 'About',
      'product': 'Product',
      'app': 'Smart App',
      'testimonials': 'Testimonials',
      'order': 'Order Now',
      'contact': 'Contact Us',

      'heroTitle': 'Your Smart Partner in\nDiabetes Management',
      'heroSubtitle': 'Advanced AI technology for precise insulin delivery without continuous sensors',
      'getStarted': 'Get Started',
      'learnMore': 'Learn More',

      'aboutTitle': 'About VIREYA',
      'aboutDescription': 'VIREYA provides an integrated smart system for diabetes monitoring and precise insulin delivery based on behavioral intelligence, without the need for continuous sensors, to provide complete comfort and safety for users.',

      'productName': 'Insulink Smart Guardian',
      'productTitle': 'Revolutionary Smart Device',
      'productDescription': 'A comprehensive smart device for monitoring and managing diabetes treatment without a direct glucose sensor. It relies on analyzing patient daily behavior and predicting low or high sugar episodes before they occur.',

      'features': 'Key Features',
      'feature1': 'Accurate automatic insulin delivery based on actual body needs',
      'feature2': 'Continuous daily insulin resistance monitoring',
      'feature3': 'Instant alerts for low or high blood sugar',
      'feature4': 'Smart behavioral AI that learns and adapts to patient lifestyle',
      'feature5': 'Works without implanted glucose sensor',
      'feature6': 'Weekly reports and analytics via the app',
      'feature7': 'Easy-to-use interface suitable for all ages',

      'appTitle': 'Smart Mobile App',
      'appFeature1': 'Daily vital data display',
      'appFeature2': 'Audio and visual alerts when intervention needed',
      'appFeature3': 'Remote monitoring by doctor or guardian',
      'appFeature4': 'Activity, sleep, and food indicators and their effect on blood sugar',

      'price': 'Price',
      'priceAmount': '80,000 EGP',
      'priceIncludes': 'Includes: Device + Mobile App + Smart Monitoring Service',

      'orderTitle': 'Order Your Device Now',
      'fullName': 'Full Name',
      'phone': 'Phone Number',
      'city': 'City/Governorate',
      'address': 'Detailed Address',
      'paymentMethod': 'Payment Method',
      'cash': 'Cash on Delivery',
      'transfer': 'Bank Transfer',
      'vodafone': 'Vodafone Cash',
      'notes': 'Special Notes (Optional)',
      'submit': 'Submit Order',
      'orderSuccess': 'Order submitted successfully! We will contact you soon.',

      'testimonial1': 'From the first week, I felt comfort and confidence.. The device treats me as if it understands my body.',
      'testimonial1Name': 'Mohamed, 42 years old',
      'testimonial2': 'Made my son live his day normally without worrying about sugar.',
      'testimonial2Name': 'Um Youssef',

      'contactTitle': 'Contact Us',
      'whatsapp': 'WhatsApp',
      'email': 'Email',
      'location': 'Cairo - Egypt',

      'policies': 'Policies',
      'privacy': 'Privacy: All user data is completely confidential and protected',
      'shipping': 'Shipping: Through trusted companies to ensure product safety',
      'warranty': 'Warranty: Full year against manufacturing defects',
      'support': 'Technical Support: Available 24/7 via app or WhatsApp',

      'delivery': 'Delivery within Egypt: 3 to 7 business days',
      'return': 'Return Policy: Return within 14 days in case of technical defect',

      'rights': '© 2024 VIREYA. All rights reserved.',
    },
    'ar': {
      'appTitle': 'VIREYA',
      'tagline': 'ذكاء يعتني بصحتك',
      'home': 'الرئيسية',
      'about': 'عن المنتج',
      'product': 'المنتج',
      'app': 'التطبيق الذكي',
      'testimonials': 'آراء المستخدمين',
      'order': 'اطلب الآن',
      'contact': 'اتصل بنا',

      'heroTitle': 'شريكك الذكي في\nإدارة مرض السكري',
      'heroSubtitle': 'تقنية ذكاء اصطناعي متقدمة لضخ الأنسولين بدقة دون حساسات مستمرة',
      'getStarted': 'ابدأ الآن',
      'learnMore': 'اعرف المزيد',

      'aboutTitle': 'عن VIREYA',
      'aboutDescription': 'VIREYA تقدم نظامًا ذكيًا متكاملًا لمتابعة مرضى السكري وضخ الأنسولين بدقة اعتمادًا على الذكاء السلوكي، دون الحاجة لحساسات مستمرة، لتوفير راحة وأمان كامل للمستخدمين.',

      'productName': 'Insulink Smart Guardian',
      'productTitle': 'جهاز ذكي ثوري',
      'productDescription': 'جهاز ذكي متكامل لمتابعة وتنظيم علاج مرضى السكري بدون حساس سكر مباشر. يعتمد على تحليل سلوك المريض اليومي والتنبؤ بنوبات نقص أو ارتفاع السكر قبل حدوثها.',

      'features': 'المميزات الرئيسية',
      'feature1': 'ضخ تلقائي دقيق للأنسولين حسب احتياج الجسم الفعلي',
      'feature2': 'متابعة مستمرة لمقاومة الأنسولين يوميًا',
      'feature3': 'تنبيهات فورية لحالات انخفاض أو ارتفاع السكر',
      'feature4': 'نظام ذكاء سلوكي يتعلم نمط حياة المريض ويتكيف معه',
      'feature5': 'يعمل بدون حساس سكر مزروع',
      'feature6': 'تقارير وتحليلات أسبوعية عبر التطبيق',
      'feature7': 'واجهة سهلة الاستخدام ومناسبة لجميع الأعمار',

      'appTitle': 'التطبيق الذكي',
      'appFeature1': 'عرض البيانات الحيوية اليومية',
      'appFeature2': 'تنبيهات صوتية ومرئية عند الحاجة لتدخل',
      'appFeature3': 'متابعة الطبيب أو ولي الأمر عن بعد',
      'appFeature4': 'مؤشرات لمستوى النشاط، النوم، والطعام وتأثيرهم على السكر',

      'price': 'السعر',
      'priceAmount': '80,000 جنيه',
      'priceIncludes': 'يشمل: الجهاز + تطبيق الموبايل + خدمة المتابعة الذكية',

      'orderTitle': 'اطلب جهازك الآن',
      'fullName': 'الاسم الكامل',
      'phone': 'رقم الهاتف',
      'city': 'المحافظة / المدينة',
      'address': 'العنوان التفصيلي',
      'paymentMethod': 'طريقة الدفع',
      'cash': 'كاش عند الاستلام',
      'transfer': 'تحويل بنكي',
      'vodafone': 'فودافون كاش',
      'notes': 'ملاحظات خاصة (اختياري)',
      'submit': 'إرسال الطلب',
      'orderSuccess': 'تم إرسال الطلب بنجاح! سنتواصل معك قريبًا.',

      'testimonial1': 'من أول أسبوع حسّيت براحة وثقة.. الجهاز بيتعامل معايا كأنه فاهم جسمي.',
      'testimonial1Name': 'محمد، 42 سنة',
      'testimonial2': 'خلّى ابني يعيش يومه طبيعي من غير قلق من السكر.',
      'testimonial2Name': 'أم يوسف',

      'contactTitle': 'تواصل معنا',
      'whatsapp': 'واتساب',
      'email': 'البريد الإلكتروني',
      'location': 'القاهرة - مصر',

      'policies': 'السياسات',
      'privacy': 'الخصوصية: جميع بيانات المستخدمين سرّية ومحمية تمامًا',
      'shipping': 'الشحن: يتم من خلال شركات موثوقة لضمان سلامة المنتج',
      'warranty': 'الضمان: سنة كاملة ضد عيوب التصنيع',
      'support': 'الدعم الفني: متاح 24/7 عبر التطبيق أو الواتساب',

      'delivery': 'التوصيل داخل مصر: من 3 إلى 7 أيام عمل',
      'return': 'سياسة الإرجاع: استرجاع خلال 14 يومًا في حالة وجود عيب فني',

      'rights': '© 2024 VIREYA. جميع الحقوق محفوظة.',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]![key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}