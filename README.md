# Jamallek — جمالك

تطبيق وصفات طبيعية من البيت، بالعربي المصري. وصفات للبشرة والشعر والجسم والبيت،
كل واحدة بمكوناتها بالكمية، وخطواتها، ووقتها، وكام مرة في الأسبوع، وتحذيراتها.

## تشغيل المشروع

المشروع ده فيه الكود والمحتوى. مجلدات `android/` و `web/` بتتولد بأمر واحد:

    flutter create . --platforms android,web
    flutter pub get
    flutter run

## بناء APK

    flutter build apk --release --target-platform android-arm64

الملف بيطلع في `build/app/outputs/flutter-apk/app-release.apk`.

ملاحظة: `android/app/build.gradle.kts` فيه `isMinifyEnabled = false` و
`isShrinkResources = false` لأن R8 كان بيخلص ذاكرة على أجهزة البناء الصغيرة.
لو الجهاز عنده ذاكرة كفاية، ينفع تشيلهم ويرجع الحجم أصغر.

## بناء الويب

    flutter build web --release

## المحتوى

كل الوصفات في `assets/data/recipes.json`، وكل المكونات ومرادفاتها في
`assets/data/ingredients.json`. تعديل المحتوى مش محتاج لمس الكود.

## الاسم واللوجو

الاسم في مكان واحد: `lib/app_config.dart`. وليبل الأندرويد في
`android/app/src/main/AndroidManifest.xml`. الاتنين بيتغيروا بأمر واحد:

    tool/rename.sh "جمالك" path/to/logo.png

## الترخيص

كود التطبيق مبني على أفكار وكود من morphcook-refined (MIT، Cedric Mössner)،
ونص الترخيص في `assets/licenses/MORPHCOOK-MIT.txt` وبيظهر جوه التطبيق في
شاشة «عن التطبيق». الخط IBM Plex Sans Arabic تحت رخصة OFL 1.1، ونصها في
`assets/licenses/OFL-IBMPlexSansArabic.txt`.

## النشر التلقائي

كل دفعة على `main` بتشغّل `.github/workflows/build.yml`:

- نسخة الويب بتتبني وتتنشر على GitHub Pages: https://hozaifa98.github.io/jamallek/
- أبك release لمعمارية arm64 بيتبنى، بيتحفظ كأرتيفاكت اسمه `jamallek-apk`، وبيتنشر على الموقع كمان على لينك مباشر: https://hozaifa98.github.io/jamallek/app/download.apk

الأبك الحالي موقّع بمفتاح الـdebug بتاع Flutter، فبيتثبت على التليفون عادي، لكن جوجل بلاي هيرفضه. لو هننشره على المتجر، لازم مفتاح توقيع خاص.

## البنية على الموقع

- `/` — الصفحة الرئيسية، HTML ثابت من مجلد `site/` (من غير خطوة بناء).
- `/app/` — تطبيق الويب (Flutter، `base-href` على `/jamallek/app/`).
- `/app/download.apk` — الأبك، نفس اللينك اللي بيتبعت للناس.
