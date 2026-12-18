# جمالك — Jamallek

تطبيق وصفات طبيعية للعناية، Flutter، بالعربي واتجاه من اليمين للشمال.

- الويب: https://hozaifa98.github.io/jamallek/
- الأبك: من آخر تشغيل ناجح في **Actions** ← أرتيفاكت `jamallek-apk`.

## النشر

كل دفعة على `main` بتبني نسخة الويب وتنشرها على GitHub Pages، وتبني أبك release لمعمارية arm64 كأرتيفاكت في نفس التشغيل.

الملف `.github/workflows/build.yml` هو المسؤول. لو مجلدات `android` أو `web` مش موجودة، التشغيل بينشئها بـ `flutter create . --platforms android,web` قبل البناء.
