import os, zipfile

root = '/home/sandbox/proj/wasfaty'
out = '/downloads/jamallek-source.zip'
os.makedirs('/downloads', exist_ok=True)

skip_dirs = {'build', '.dart_tool', '.idea', '.git', 'node_modules', '.gradle'}
skip_files = {'wasfaty.iml', 'pubspec.lock', '.metadata'}

count = 0
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = sorted(d for d in dirnames if d not in skip_dirs)
        for f in sorted(filenames):
            full = os.path.join(dirpath, f)
            rel = os.path.relpath(full, root)
            if f in skip_files or f.endswith('.iml'):
                continue
            if '__pycache__' in rel:
                continue
            z.write(full, os.path.join('jamallek', rel))
            count += 1

size = os.path.getsize(out)
print('files:', count)
print('bytes:', size)
print('MB:', round(size / (1024 * 1024), 2))
with zipfile.ZipFile(out) as z:
    names = z.namelist()
print('top-level dirs:', sorted({n.split('/')[1] for n in names if n.count('/') >= 1 and len(n.split('/')) > 1}))
print('has recipes.json:', any('recipes.json' in n for n in names))
print('has fonts:', sum(1 for n in names if n.endswith('.ttf')))
