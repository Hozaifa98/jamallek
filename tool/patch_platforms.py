import json, os, re

os.chdir('/home/sandbox/proj/wasfaty')

# 1) ليبل الأندرويد (اسم المتجر)
m = 'android/app/src/main/AndroidManifest.xml'
s = open(m, encoding='utf-8').read()
s = re.sub(r'android:label="[^"]*"', 'android:label="Jamallek"', s)
open(m, 'w', encoding='utf-8').write(s)

# 2) ذاكرة Gradle
open('android/gradle.properties', 'w', encoding='utf-8').write(
    'org.gradle.jvmargs=-Xmx768m -XX:MaxMetaspaceSize=512m -XX:+UseSerialGC -Dfile.encoding=UTF-8\n'
    'org.gradle.parallel=false\n'
    'org.gradle.workers.max=1\n'
    'org.gradle.daemon=false\n'
    'org.gradle.caching=false\n'
    'kotlin.daemon.jvmargs=-Xmx384m\n'
    'kotlin.compiler.execution.strategy=in-process\n'
    'android.useAndroidX=true\n'
    'android.enableJetifier=false\n')

# 3) R8 مقفول
p = 'android/app/build.gradle.kts'
s = open(p, encoding='utf-8').read()
if 'isMinifyEnabled' not in s:
    s = re.sub(
        r'(release \{\n(?:.*\n)*?\s*signingConfig = signingConfigs\.getByName\("debug"\)\n)',
        r'\1            isMinifyEnabled = false\n            isShrinkResources = false\n',
        s, count=1)
    open(p, 'w', encoding='utf-8').write(s)

# 4) نصوص الويب
p = 'web/index.html'
s = open(p, encoding='utf-8').read()
s = s.replace('<html>', '<html lang="ar" dir="rtl">')
s = s.replace('content="A new Flutter project."',
              'content="وصفات طبيعية من البيت للبشرة والشعر والجسم والبيت، بالعربي المصري."')
s = s.replace('content="wasfaty"', 'content="جمالك"')
s = re.sub(r'<title>.*?</title>', '<title>جمالك</title>', s)
if 'name="theme-color"' not in s:
    s = s.replace('</head>', '  <meta name="theme-color" content="#D6336C">\n</head>')
open(p, 'w', encoding='utf-8').write(s)

m = 'web/manifest.json'
d = json.load(open(m, encoding='utf-8'))
d.update({
    'name': 'Jamallek — جمالك',
    'short_name': 'جمالك',
    'description': 'وصفات طبيعية من البيت للبشرة والشعر والجسم والبيت.',
    'lang': 'ar',
    'dir': 'rtl',
    'start_url': '.',
    'display': 'standalone',
    'background_color': '#FFFBFD',
    'theme_color': '#D6336C',
})
json.dump(d, open(m, 'w', encoding='utf-8'), ensure_ascii=False, indent=4)

print('label:', re.search(r'android:label="[^"]*"', open('android/app/src/main/AndroidManifest.xml', encoding='utf-8').read()).group())
print('minify off:', 'isMinifyEnabled = false' in open('android/app/build.gradle.kts', encoding='utf-8').read())
print('title:', re.search(r'<title>.*?</title>', open('web/index.html', encoding='utf-8').read()).group())
print('manifest:', d['name'])
