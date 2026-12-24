import os, re, subprocess, sys

def read(p):
    with open(p, encoding='utf-8') as f: return f.read()
def write(p, s):
    with open(p, 'w', encoding='utf-8') as f: f.write(s)

def match(s, i, op, cl):
    # i at opening char; return index just past matching close, skipping strings/comments
    depth = 0; j = i; n = len(s)
    while j < n:
        c = s[j]
        if c in "'\"":
            q = c; j += 1
            while j < n and s[j] != q:
                if s[j] == '\\': j += 1
                j += 1
        elif s.startswith('//', j):
            k = s.find('\n', j); j = n if k < 0 else k
            continue
        elif s.startswith('/*', j):
            k = s.find('*/', j); j = n if k < 0 else k + 2
            continue
        elif c == op: depth += 1
        elif c == cl:
            depth -= 1
            if depth == 0: return j + 1
        j += 1
    raise ValueError('unbalanced %s at %d' % (op, i))

def drop_lines(s, *needles):
    return ''.join(l for l in s.splitlines(True) if not any(x in l for x in needles))

def delete_if(s, cond):
    # delete every if(cond){..} (keeping else-branch body if present)
    pat = re.compile(r'if\s*\(\s*' + cond + r'\s*\)\s*\{')
    while True:
        m = pat.search(s)
        if not m: return s
        end = match(s, m.end() - 1, '{', '}')
        rest = s[end:]
        em = re.match(r'\s*else\s*\{', rest)
        if em:
            eend = match(s, end + em.end() - 1, '{', '}')
            body = s[end + em.end():eend - 1]
            s = s[:m.start()] + body + s[eend:]
        else:
            s = s[:m.start()] + s[end:]

def unwrap_if(s, cond):
    pat = re.compile(r'if\s*\(\s*' + cond + r'\s*\)\s*\{')
    m = pat.search(s)
    if not m: return s
    end = match(s, m.end() - 1, '{', '}')
    return s[:m.start()] + s[m.end():end - 1] + s[end:]

def delete_call(s, call, marker):
    i = s.index(marker)
    start = s.rindex(call + '(', 0, i)
    # include leading indentation
    ls = s.rfind('\n', 0, start) + 1
    if s[ls:start].strip() == '': start = ls
    end = match(s, s.index('(', start), '(', ')')
    if end < len(s) and s[end] in ',;': end += 1
    if end < len(s) and s[end] == '\n': end += 1
    return s[:start] + s[end:]

def delete_method(s, name):
    m = re.search(r'(?m)^[ \t]*(?:[\w<>?,]+[ \t]+)?' + re.escape(name) + r'\s*\(', s)
    if not m:
        print('method not found:', name); return s
    start = m.start()
    # swallow preceding doc/comment lines
    while True:
        prev_end = start - 1
        if prev_end <= 0: break
        prev_start = s.rfind('\n', 0, prev_end) + 1
        line = s[prev_start:prev_end].strip()
        if line.startswith('///') or line.startswith('//'):
            start = prev_start
        else: break
    paren_end = match(s, s.index('(', m.start()), '(', ')')
    brace = s.index('{', paren_end)
    # arrow body?
    arrow = s.find('=>', paren_end)
    if 0 <= arrow < brace:
        end = s.index(';', arrow) + 1
    else:
        end = match(s, brace, '{', '}')
    if end < len(s) and s[end] == '\n': end += 1
    return s[:start] + s[end:]

def sub(s, a, b, flags=0):
    s2 = re.sub(a, b, s, flags=flags)
    if s2 == s: print('no-op sub:', a[:60])
    return s2

# ---------- geometry / bridge / prefs ----------
p = 'app/lib/keyboard/keyboard_geometry.dart'; s = read(p)
s = drop_lines(s, 'enum MechanismView')
write(p, s)

p = 'app/lib/keyboard/keyboard_bridge.dart'; s = read(p)
s = drop_lines(s, 'mechanismView', 'viewMode')
write(p, s)

p = 'app/android/app/src/main/kotlin/com/typewriter/keyboard/typewriter_keyboard/PrefsStore.kt'; s = read(p)
s = drop_lines(s, 'MECHANISM_VIEW', 'mechanismView')
write(p, s)

# ---------- companion ----------
p = 'app/lib/app/companion_app.dart'; s = read(p)
s = delete_call(s, 'Expanded', "'Crystal'")
s = s.replace('const SizedBox(width: 8),\n                FilterChip(', 'FilterChip(', 1)
s = s.replace('assets/images/typewriter_logo.png', 'assets/images/typewriter_logo.webp')
write(p, s)

# ---------- widget ----------
p = 'app/lib/keyboard/typewriter_keyboard_widget.dart'; s = read(p)
s = drop_lines(s, 'mechanismView: _prefs.viewMode')
s = delete_call(s, '_quickTile', "'Mechanism View'")
write(p, s)

# ---------- painter ----------
p = 'app/lib/keyboard/typewriter_painter.dart'; s = read(p)
s = drop_lines(s, 'final MechanismView mechanismView;', 'this.mechanismView = MechanismView.classic,', 'oldDelegate.mechanismView')
s = unwrap_if(s, r'mechanismView != MechanismView\.blueprint')
s = s.replace('_drawKeycapsOrBlueprintLegends', '_drawKeycaps')
s = delete_if(s, r'mechanismView == MechanismView\.blueprint')
s = delete_method(s, '_drawBlueprintLegends')
s = sub(s, r'final deckImg = mechanismView == MechanismView\.blueprint\s*\? \(cache\.blueprintDeckImage \?\? cache\.deckImage\)\s*: cache\.deckImage;', 'final deckImg = cache.deckImage;')
s = delete_if(s, r'mechanismView == MechanismView\.blueprint && def\.special == KeySpecial\.emoji')
# spacebar: keep classic body, drop crystal/blueprint tail of the method
mi = s.index('void _drawSpacebarMechanics')
ifm = re.search(r'if\s*\(mechanismView == MechanismView\.classic\)\s*\{', s[mi:])
ib = mi + ifm.end() - 1
ie = match(s, ib, '{', '}')
body = s[ib + 1:ie - 1].replace('      return;\n', '')
mb = s.index('{', mi); me = match(s, mb, '{', '}')
s = s[:mi + ifm.start()] + body + s[me - 1:]
s = sub(s, r'final img = mechanismView == MechanismView\.crystal\s*\? sprite\.crystalRestImage\s*: sprite\.restImage;', 'final img = sprite.restImage;')
s = drop_lines(s, 'final isCrystal =')
s = unwrap_if(s, r'!isCrystal')
s = s.replace('final topImg = isCrystal ? sprite.crystalTopImage : sprite.topImage;', 'final topImg = sprite.topImage;')
s = s.replace('final pressedImg = isCrystal ? sprite.crystalPressedTopImage : sprite.pressedTopImage;', 'final pressedImg = sprite.pressedTopImage;')
for meth in ('_drawTwelveTurnCoilSpring', '_drawFallbackSpaceEar'):
    s = delete_method(s, meth)
write(p, s)

# ---------- bake cache ----------
p = 'app/lib/keyboard/keyboard_bake_cache.dart'; s = read(p)
# blueprint deck bake block
s = sub(s, r'// 4b\. Bake clean studio.*?bpPic\.dispose\(\);\n', '', flags=re.S)
s = delete_if(s, r'crystal && !def\.isRed')
s = delete_if(s, r'crystal')
s = sub(s, r'final inkColor = crystal.*?;', 'final inkColor = def.isRed ? (pressed ? const Color(0xFF1D0408) : const Color(0xFF2A050A)) : (pressed ? const Color(0xFF191C22) : const Color(0xFF1F2228));', flags=re.S)
s = s.replace('crystal ? 0x3A : 0x6E', '0x6E').replace('crystal ? 0x36 : 0x66', '0x66')
s = drop_lines(s, 'crystalRestImage', 'crystalTopImage', 'crystalPressedTopImage', 'blueprintDeckImage', 'spaceEarLeft', 'spaceEarRight', 'bool crystal = false,', 'crystal: crystal,')
s = s.replace(', required bool crystal', '').replace(', crystal: false', '')
s = delete_method(s, '_bakeSpaceEarSprite')
write(p, s)

# scrub theme words left in comments of the two rendering files
for p in ('app/lib/keyboard/typewriter_painter.dart', 'app/lib/keyboard/keyboard_bake_cache.dart'):
    s = read(p)
    s = s.replace('Crystal', 'Classic').replace('crystal', 'classic').replace('Blueprint', 'Classic').replace('blueprint', 'classic')
    write(p, s)

# ---------- test ----------
p = 'app/test/keyboard_test.dart'; s = read(p)
s = s.replace('Quick Studio Menu switches MechanismView, opens Clipboard & Emoji categories', 'Quick Studio Menu opens Clipboard & Emoji categories')
s = drop_lines(s, "find.text('Mechanism View')", "find.text('Crystal Glass')", "find.text('Crystal')", "find.text('Blueprint')")
s = s.replace("expect(find.text('Auto-Correct on Space'), findsOneWidget);", "expect(find.text('Slow-Mo'), findsOneWidget);\n      expect(find.text('Auto-Correct on Space'), findsOneWidget);")
write(p, s)

# ---------- pubspec / gradle ----------
p = 'app/pubspec.yaml'; s = read(p)
s = sub(s, r'^version:.*$', 'version: 1.5.0+6', flags=re.M)
s = s.replace('assets/images/typewriter_logo.png', 'assets/images/typewriter_logo.webp')
write(p, s)

p = 'app/android/app/build.gradle.kts'; s = read(p)
s = s.replace('keyPassword = System.getenv("TYPEWRITER_KEY_PASSWORD")', 'keyPassword = System.getenv("TYPEWRITER_KEY_PASSWORD")\n            enableV1Signing = true\n            enableV2Signing = true\n            enableV3Signing = true')
s = s.replace('signingConfig = signingConfigs.getByName("release")', 'signingConfig = signingConfigs.getByName("release")\n            isMinifyEnabled = true\n            isShrinkResources = true\n            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"))')
write(p, s)

# ---------- logo: shrink to webp ----------
try:
    from PIL import Image
    im = Image.open('app/assets/images/typewriter_logo.png')
    print('logo before', im.size, os.path.getsize('app/assets/images/typewriter_logo.png'))
    im.thumbnail((512, 512))
    im.save('app/assets/images/typewriter_logo.webp', quality=82, method=6)
    os.remove('app/assets/images/typewriter_logo.png')
    print('logo after', im.size, os.path.getsize('app/assets/images/typewriter_logo.webp'))
except Exception as e:
    print('logo conversion skipped:', e)
    # revert path changes
    for p in ('app/lib/app/companion_app.dart', 'app/pubspec.yaml'):
        write(p, read(p).replace('typewriter_logo.webp', 'typewriter_logo.png'))

print('transform done')
