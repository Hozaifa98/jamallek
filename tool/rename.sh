#!/usr/bin/env bash
# تغيير اسم التطبيق واللوجو من مكان واحد.
#   tool/rename.sh "جمالك" /path/to/logo.png
set -euo pipefail
cd "$(dirname "$0")/.."

NAME="${1:-}"
LOGO="${2:-}"

if [ -z "$NAME" ]; then
  echo "الاستخدام: tool/rename.sh \"الاسم اللي جوه التطبيق\" [مسار اللوجو]"
  exit 1
fi

python3 - "$NAME" <<'PY'
import re, sys
name = sys.argv[1]
p = 'lib/app_config.dart'
s = open(p, encoding='utf-8').read()
s = re.sub(r"static const String appName = '.*?';",
           "static const String appName = '%s';" % name, s)
open(p, 'w', encoding='utf-8').write(s)
print('اسم التطبيق بقى:', name)
PY

if [ -n "$LOGO" ]; then
  cp "$LOGO" assets/data/logo.png
  python3 - <<'PY'
import re
p = 'lib/app_config.dart'
s = open(p, encoding='utf-8').read()
s = re.sub(r"static const String\? logoAsset = .*?;",
           "static const String? logoAsset = 'assets/data/logo.png';", s)
open(p, 'w', encoding='utf-8').write(s)
print('اللوجو اتحط في assets/data/logo.png')
PY
fi

echo "بعد كده: flutter build apk --release"
