# HASHEM SPSS PRO ULTIMATE — Android / Flutter

هذه حزمة مشروع Flutter أولية متقدمة لتشغيل واجهة إحصائية محلية داخل Android WebView.

## المحتويات
- `lib/main.dart`: غلاف Flutter وتهيئة WebView.
- `assets/web/index.html`: واجهة ULTIMATE ومحرك التحليلات المحلي.
- `assets/web/original_source.html`: نسخة المصدر الأصلي كما استلمناها، محفوظة للرجوع.
- `android/`: إعداد Android الأساسي.

## التحليلات الموجودة في واجهة HTML
- Descriptive Statistics وFrequencies.
- Pearson وSpearman Correlation.
- Simple Linear Regression (الوصفية الأساسية؛ لا يتضمن اختبار F للانحدار أو فترات الثقة).
- One-Sample وIndependent وPaired T-Tests.
- One-Way ANOVA.
- Mann–Whitney U وWilcoxon Signed-Rank وKruskal–Wallis (تقريبات طبيعية؛ بعض تصحيحات التعادل غير مطبقة).
- Crosstabs + Pearson Chi-Square.
- Chi-Square Goodness of Fit بافتراض تساوي التكرارات المتوقعة.
- Cronbach's Alpha للمتغيرين المحددين فقط (ليس بديلاً عن تحليل مقياس متعدد البنود).
- رسوم Histogram وBar وLine وScatter وBoxplot وPie.
- Data View وVariable View وTransform، واستيراد/تصدير CSV وحفظ/فتح JSON محلياً.

## ملاحظات مهمة عن الجودة
- هذه نسخة تطويرية وليست برنامجاً مكافئاً بالكامل لـ IBM SPSS.
- لا تدعم ملفات SPSS SAV حالياً.
- اختبارات Mann–Whitney وWilcoxon وKruskal–Wallis تستخدم تقريباً طبيعياً ولا تطبق كل تصحيحات التعادل؛ يجب الحذر في العينات الصغيرة.
- الانحدار لا يعرض حالياً جدول ANOVA للانحدار أو فترات الثقة.
- اختبار Cronbach's Alpha الحالي يقتصر على متغيرين مختارين، لذلك يلزم تطويره إلى اختيار مجموعة عناصر قبل استخدامه في دراسة فعلية.
- استيراد الملفات وتنزيلها عبر WebView قد يختلف حسب إصدار Android/Plugin، ويجب اختباره داخل Klencod وعلى الهاتف.
- لم يتم بناء APK في بيئة الإنشاء الحالية، ولم يتم اختباره على هاتف فعلي. لا تعتبر ZIP APK جاهزاً للتثبيت.

## البناء الصحيح في Klencod / GitHub Actions
**هذا مشروع Flutter وليس مشروع Kotlin/Gradle مستقل.** لا تستخدم قالب أو مهمة `klencod-kotlin` التي تشغّل `gradle :app:assembleDebug` من جذر المستودع؛ ملفات Gradle الخاصة بأندرويد موجودة داخل مجلد `android/`، بينما جذر Flutter يحتوي `pubspec.yaml`.

1. استورد مجلد المشروع الذي يحتوي مباشرةً على `pubspec.yaml` و`lib/` و`assets/`.
2. اختر نوع مشروع Flutter أو أمر Flutter، وليس Kotlin Native.
3. نفّذ `flutter pub get` ثم `flutter analyze` ثم `flutter build apk --release`.
4. أضفت سير عمل GitHub Actions الصحيح في `.github/workflows/flutter-android.yml`؛ شغّله يدوياً من Actions إذا كانت Klencod تبني عبر GitHub Actions.
5. ملف APK الناتج يكون في `build/app/outputs/flutter-apk/app-release.apk`.

إذا كانت Klencod لا تدعم Flutter إطلاقاً، فلا يمكن إصلاح ذلك بتعديل ملف Kotlin؛ أنشئ مشروع Flutter جديداً فيها أو استخدم بيئة بناء Flutter. لا تشغّل مهمة Kotlin على هذا الأرشيف.

إذا كانت Klencod لا تولّد ملفات Android Gradle الناقصة تلقائياً، أنشئ مشروع Flutter جديداً فارغاً من داخل IDE ثم انسخ `lib/` و`assets/` و`pubspec.yaml` إليه.


## إصلاح توافق Flutter / Android Gradle Plugin
- تم تحديث Android Gradle Plugin من 8.6.1 إلى 8.11.1 ليتوافق مع حد Flutter 3.47.2 الظاهر في سجل البناء.
- تم تثبيت Gradle Wrapper على 8.13، وهو الإصدار المطلوب لهذه السلسلة من Android Gradle Plugin.
- لم يتم تغيير محرك التحليلات أو واجهة HTML في هذا الإصلاح؛ التغيير مخصص لإعدادات البناء فقط.
- يلزم إعادة تشغيل `flutter pub get` ثم `flutter build apk --release`. نجاح البناء لا يمكن تأكيده قبل تشغيله في بيئة Klencod/CI.
