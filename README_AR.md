# ALAA DESIGNER — مشروع Flutter الأولي

هذا مستودع مصدر لتطبيق Android أصلي باستخدام Flutter، وليس WebView.

## الموجود حالياً
- واجهة عربية RTL وهوية أزرق داكن وذهبي.
- شاشة رئيسية وتنقل سفلي للخدمات والأعمال والباقات والعروض.
- تجهيز استدعاء بيانات Supabase من الجداول: `app_services`, `app_projects`, `app_packages`, `app_offers`.
- زر تواصل واتساب على الرقم التجاري المحدد.
- شعار العلامة داخل `assets/logo.png`.

## التشغيل والبناء
1. ثبّت Flutter SDK في بيئة بناء سحابية أو استخدم خدمة بناء تدعم Flutter.
2. نفّذ `flutter pub get`.
3. مرّر مفتاح Supabase العام (publishable/anon key) كمتغير بناء، ولا تضع service_role key في التطبيق:
   `flutter build apk --release --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLIC_KEY`
4. لبناء Google Play:
   `flutter build appbundle --release --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLIC_KEY`

## ملاحظات مهمة
- هذه نسخة تأسيسية قابلة للتطوير وليست إصداراً نهائياً مختبراً أو منشوراً.
- يلزم مطابقة أسماء أعمدة جداول Supabase الفعلية مع واجهة التطبيق، وإضافة تفاصيل الصور والحقول قبل اعتماد الإصدار.
- إشعارات Firebase، شاشة التفاصيل، تسجيل دخول المدير، واختبارات الأجهزة وإعداد توقيع Google Play مراحل لاحقة قبل التسليم النهائي.
- لا ترفع أي مفتاح `service_role` أو كلمة مرور إلى GitHub.
