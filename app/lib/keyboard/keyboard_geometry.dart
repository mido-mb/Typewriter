import 'dart:ui';

/// Authentic 1320 x 1040 precision-machined studio typewriter coordinate system:
/// - Matches original video proportions (17 milled top slots, 120u sculpted keycaps)
/// - Crisp 8u horizontal clearance and balanced 22u/26u/46u row breathing room
/// - Clean mechanical undercarriage terminating behind Row 4 with only Spacebar brackets & 4 loops below
class KeyboardMetrics {
  static const double designWidth = 1320.0;
  static const double designHeight = 1040.0;
  static const double aspectRatio = designHeight / designWidth;

  static const int slotCount = 17;
  static const double slotPitch = 47.9;
  static const double slotStartX =
      272.0; // exact match to reference 17 milled slots (272 .. 1038)
  static const double slotY = 179.0;
  static const double slotH = 74.0;
  static const double slotW = 21.0;

  static const List<double> rowY = [365.0, 500.0, 645.0, 804.0];
  static const double keyDiameter = 116.0;
}

class KnuckleDef {
  final double x;
  final double y;
  final double w;

  const KnuckleDef({required this.x, required this.y, required this.w});
}

class StemDef {
  final double x;
  final double len;
  final KnuckleDef? knuckle;

  const StemDef({required this.x, required this.len, this.knuckle});
}

enum KeySpecial { none, shift, backspace, mode, emoji, space, returnKey }

class KeyDef {
  final String id;
  final int row;
  final int col;
  final double x;
  final double y;
  final double w;
  final double h;
  final List<Object>
  bars; // int (0..16) or String ('L0','L1','R0','R1','SPACE')
  final KeySpecial special;
  final bool pill;
  final bool isRed;
  final bool heavy;
  final StemDef? stem;

  const KeyDef({
    required this.id,
    required this.row,
    required this.col,
    required this.x,
    required this.y,
    required this.w,
    required this.h,
    required this.bars,
    this.special = KeySpecial.none,
    this.pill = false,
    this.isRed = false,
    this.heavy = false,
    this.stem,
  });

  Rect get hitRect =>
      Rect.fromCenter(center: Offset(x, y), width: w + 10.0, height: h + 26.0);
}

enum KeyboardLayer { abc, num, sym, arabic, arabicShift, numArabic, symArabic }

class LayerConfig {
  final List<String> r1;
  final List<String> r2;
  final List<String> r3;
  final String? shiftText;
  final String modeLabel;
  final bool modeNumStyle;

  const LayerConfig({
    required this.r1,
    required this.r2,
    required this.r3,
    required this.shiftText,
    required this.modeLabel,
    required this.modeNumStyle,
  });
}

const Map<KeyboardLayer, LayerConfig> kKeyboardLayers = {
  KeyboardLayer.abc: LayerConfig(
    r1: ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
    r2: ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
    r3: ['Z', 'X', 'C', 'V', 'B', 'N', 'M'],
    shiftText: null,
    modeLabel: '123',
    modeNumStyle: true,
  ),
  KeyboardLayer.arabic: LayerConfig(
    r1: ['ض', 'ص', 'ث', 'ق', 'ف', 'غ', 'ع', 'ه', 'خ', 'ح', 'ج'],
    r2: ['ش', 'س', 'ي', 'ب', 'ل', 'ا', 'ت', 'ن', 'م', 'ك', 'ط'],
    r3: ['ذ', 'ء', 'ؤ', 'ر', 'ى', 'ة', 'و', 'ز', 'ظ', 'د'],
    shiftText: null,
    modeLabel: '123',
    modeNumStyle: true,
  ),
  KeyboardLayer.arabicShift: LayerConfig(
    r1: ['پ', 'ڨ', 'لا', 'ى', 'ء', 'ؤ', 'ئ', 'آ', 'أ', 'إ', 'چ'],
    r2: ['ـ', 'ْ', 'ّ', 'ِ', 'ُ', 'َ', 'ٍ', 'ٌ', 'ً', 'ٰ', 'ٓ'],
    r3: ['لا', '!', '.', ':', '؛', '،', '؟', '«', '»', 'ـ'],
    shiftText: 'ع',
    modeLabel: '123',
    modeNumStyle: true,
  ),
  KeyboardLayer.num: LayerConfig(
    r1: ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'],
    r2: ['@', '#', r'$', '_', '&', '-', '+', '(', ')', '/'],
    r3: ['*', '"', "'", ':', ';', '!', '?'],
    shiftText: r'=\<',
    modeLabel: 'ABC',
    modeNumStyle: false,
  ),
  KeyboardLayer.sym: LayerConfig(
    r1: ['[', ']', '{', '}', '#', '%', '^', '*', '+', '='],
    r2: ['_', '\\', '|', '~', '<', '>', '€', '£', '¥', '¢'],
    r3: ['*', '"', "'", ':', ';', '!', '?'],
    shiftText: '123',
    modeLabel: 'ABC',
    modeNumStyle: false,
  ),
KeyboardLayer.numArabic: LayerConfig(     r1: ['١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩', '٠', '.'],     r2: ['@', '#', r'$', '_', '&', '-', '+', '(', ')', '/'],     r3: ['*', '"', "'", ':', '؛', '!', '؟'],     shiftText: r'=\<',     modeLabel: 'أبج',     modeNumStyle: false,   ),   KeyboardLayer.symArabic: LayerConfig(     r1: ['[', ']', '{', '}', '#', '%', '^', '*', '+', '=', '.'],     r2: ['_', '\\', '|', '~', '<', '>', '€', '£', '¥', '¢'],     r3: ['*', '"', "'", ':', '؛', '!', '؟'],     shiftText: '١٢٣',     modeLabel: 'أبج',     modeNumStyle: false,   ), }; const Map<String, List<String>> kAccentAlternates = {
  'Q': ['1'],
  'W': ['2'],
  'E': ['3', 'è', 'é', 'ê', 'ë', 'ē', 'ė', 'ę'],
  'R': ['4'],
  'T': ['5'],
  'Y': ['6', 'ÿ'],
  'U': ['7', 'ù', 'ú', 'û', 'ü', 'ū'],
  'I': ['8', 'ì', 'í', 'î', 'ï', 'ī', 'į'],
  'O': ['9', 'ò', 'ó', 'ô', 'ö', 'œ', 'ø', 'õ', 'ō'],
  'P': ['0'],
  'A': ['à', 'á', 'â', 'ä', 'æ', 'ã', 'å', 'ā'],
  'C': ['ç', 'ć', 'č'],
  'N': ['ñ', 'ń'],
  'S': ['ß', 'ś', 'š'],
  'Z': ['ž', 'ź', 'ż'],
  '-': ['–', '—', '_', '•'],
  r'$': ['€', '£', '¥', '¢', '₹'],
  '?': ['¿'],
  '!': ['¡'],
  '.': ['…', ',', '@', '/', '.com'],
  '+': ['±', '×', '÷'],
  '=': ['≠', '≈'],
  '”': ['"', '«', '»'],
  '‘': ["'", '‚'],
  '’': ["'", '′'],
  '/': ['\\', ':'],
  'ا': ['آ', 'أ', 'إ', 'لا'],
  'و': ['ؤ'],
  'ي': ['ئ', 'ى'],
  'ة': ['ه'],
  'ه': ['ة'],
  'د': ['ذ'],
  'ت': ['ط'],
  'ض': ['ظ'],
  'ق': ['ڨ'],
  'ب': ['پ'],
  'ج': ['چ'],
  'ف': ['ڤ'],
  'ك': ['گ'],
};

/// Decorative Unicode letterforms (mathematical bold serif, like the
/// typewriter key legends). Arabic has no equivalent decorative alphabet
/// in Unicode, so Arabic letters get their own ornament instead: a
/// shadda crown on joining letters plus a tatweel (kashida) stretch
/// where it joins safely, and a superscript-alef flourish on
/// non-joining letters. Every Arabic letter is decorated, not only
/// stretched.
String decorateText(String input) {
  const upper = '𝐀𝐁𝐂𝐃𝐄𝐅𝐆𝐇𝐈𝐉𝐊𝐋𝐌𝐍𝐎𝐏𝐐𝐑𝐒𝐓𝐔𝐕𝐖𝐗𝐘𝐙';
  const lower = '𝐚𝐛𝐜𝐝𝐞𝐟𝐠𝐡𝐢𝐣𝐤𝐥𝐦𝐧𝐨𝐩𝐪𝐫𝐬𝐭𝐮𝐯𝐰𝐱𝐲𝐳';
  const digits = '𝟎𝟏𝟐𝟑𝟒𝟓𝟔𝟕𝟖𝟗';
  final up = upper.runes.toList();
  final lo = lower.runes.toList();
  final dg = digits.runes.toList();
  const joining = 'بتثجحخسشصضطظعغفقكلمنهيئڨپچڤگ';
  const arabicLetters = 'ابتثجحخدذرزسشصضطظعغفقكلمنهويةؤئءآأإٱڨپچڤگ';
  final out = StringBuffer();
  final runes = input.runes.toList();
  for (var i = 0; i < runes.length; i++) {
    final r = runes[i];
    if (r >= 0x41 && r <= 0x5A) {
      out.writeCharCode(up[r - 0x41]);
    } else if (r >= 0x61 && r <= 0x7A) {
      out.writeCharCode(lo[r - 0x61]);
    } else if (r >= 0x30 && r <= 0x39) {
      out.writeCharCode(dg[r - 0x30]);
    } else {
      out.writeCharCode(r);
      final ch = String.fromCharCode(r);
      if (arabicLetters.contains(ch)) {
        // Arabic ornament: shadda crown on joining letters,
        // superscript-alef flourish on non-joining letters.
        out.write(joining.contains(ch) ? '\u0651' : '\u0670');
        if (joining.contains(ch) &&
            i + 1 < runes.length &&
            arabicLetters.contains(String.fromCharCode(runes[i + 1]))) {
          out.write('ـ');
        }
      }
    }
  }
  return out.toString();
}

/// Offline instant translation: a built-in common-words dictionary
/// (English <-> Arabic). No network, no data leaves the device.
/// Unknown words are left unchanged. This is word-by-word, not grammar.
const Map<String, String> kEnToAr = {
  'hello': 'مرحبا',
  'hi': 'أهلا',
  'thanks': 'شكرا',
  'thank': 'شكرا',
  'yes': 'نعم',
  'no': 'لا',
  'please': 'من فضلك',
  'sorry': 'آسف',
  'good': 'جيد',
  'bad': 'سيئ',
  'morning': 'صباح',
  'night': 'ليل',
  'today': 'اليوم',
  'tomorrow': 'غدا',
  'yesterday': 'أمس',
  'now': 'الآن',
  'i': 'أنا',
  'you': 'أنت',
  'he': 'هو',
  'she': 'هي',
  'we': 'نحن',
  'they': 'هم',
  'my': 'لي',
  'your': 'لك',
  'name': 'اسم',
  'friend': 'صديق',
  'brother': 'أخ',
  'sister': 'أخت',
  'mother': 'أم',
  'father': 'أب',
  'home': 'بيت',
  'house': 'منزل',
  'work': 'عمل',
  'school': 'مدرسة',
  'time': 'وقت',
  'day': 'يوم',
  'week': 'أسبوع',
  'year': 'سنة',
  'love': 'حب',
  'happy': 'سعيد',
  'sad': 'حزين',
  'big': 'كبير',
  'small': 'صغير',
  'new': 'جديد',
  'old': 'قديم',
  'fast': 'سريع',
  'slow': 'بطيء',
  'hot': 'ساخن',
  'cold': 'بارد',
  'water': 'ماء',
  'food': 'طعام',
  'bread': 'خبز',
  'coffee': 'قهوة',
  'tea': 'شاي',
  'money': 'مال',
  'phone': 'هاتف',
  'car': 'سيارة',
  'book': 'كتاب',
  'write': 'اكتب',
  'read': 'اقرأ',
  'speak': 'تكلم',
  'listen': 'استمع',
  'go': 'اذهب',
  'come': 'تعال',
  'see': 'انظر',
  'know': 'اعرف',
  'want': 'أريد',
  'need': 'أحتاج',
  'like': 'أحب',
  'help': 'مساعدة',
  'where': 'أين',
  'when': 'متى',
  'why': 'لماذا',
  'how': 'كيف',
  'what': 'ماذا',
  'who': 'من',
  'here': 'هنا',
  'there': 'هناك',
  'very': 'جدا',
  'much': 'كثير',
  'little': 'قليل',
  'all': 'كل',
  'one': 'واحد',
  'two': 'اثنان',
  'three': 'ثلاثة',
  'first': 'أول',
  'beautiful': 'جميل',
  'strong': 'قوي',
  'easy': 'سهل',
  'hard': 'صعب',
  'right': 'صحيح',
  'wrong': 'خطأ',
  'true': 'صحيح',
  'welcome': 'مرحبا',
  'bye': 'وداعا',
  'god': 'الله',
  'peace': 'سلام',
  'life': 'حياة',
  'world': 'عالم',
  'people': 'ناس',
  'man': 'رجل',
  'woman': 'امرأة',
  'child': 'طفل',
  'city': 'مدينة',
  'country': 'بلد',
  'language': 'لغة',
  'arabic': 'عربي',
  'english': 'إنجليزي',
  'word': 'كلمة',
  'letter': 'حرف',
  'keyboard': 'لوحة مفاتيح',
  'typewriter': 'آلة كاتبة',
};
final Map<String, String> kArToEn = {
  for (final e in kEnToAr.entries) e.value: e.key,
};
String? translateWordOffline(String word) {
  final lower = word.toLowerCase();
  if (kEnToAr.containsKey(lower)) return kEnToAr[lower];
  return kArToEn[word];
}

const List<KeyDef> kBaseKeyDefs = [
  // Row 1 (exact measured face centers: y = 365, pitch = 127.2, bezel OD = 116)
  KeyDef(
    id: 'r1_0',
    row: 0,
    col: 0,
    x: 88,
    y: 365,
    w: 116,
    h: 116,
    bars: ['L0'],
    stem: StemDef(x: 88, len: 112, knuckle: KnuckleDef(x: 74, y: 474, w: 21)),
  ),
  KeyDef(
    id: 'r1_1',
    row: 0,
    col: 1,
    x: 215,
    y: 365,
    w: 116,
    h: 116,
    bars: ['L1', 0],
    stem: StemDef(x: 225, len: 142, knuckle: KnuckleDef(x: 214, y: 542, w: 22)),
  ),
  KeyDef(
    id: 'r1_2',
    row: 0,
    col: 2,
    x: 342,
    y: 365,
    w: 116,
    h: 116,
    bars: [1, 2],
    stem: StemDef(x: 342, len: 250),
  ),
  KeyDef(
    id: 'r1_3',
    row: 0,
    col: 3,
    x: 469,
    y: 365,
    w: 116,
    h: 116,
    bars: [4],
    stem: StemDef(x: 469, len: 355),
  ),
  KeyDef(
    id: 'r1_4',
    row: 0,
    col: 4,
    x: 596,
    y: 365,
    w: 116,
    h: 116,
    bars: [7],
    stem: StemDef(x: 596, len: 355),
  ),
  KeyDef(
    id: 'r1_5',
    row: 0,
    col: 5,
    x: 724,
    y: 365,
    w: 116,
    h: 116,
    bars: [9, 10],
    stem: StemDef(x: 724, len: 355),
  ),
  KeyDef(
    id: 'r1_6',
    row: 0,
    col: 6,
    x: 851,
    y: 365,
    w: 116,
    h: 116,
    bars: [12],
    stem: StemDef(x: 851, len: 355),
  ),
  KeyDef(
    id: 'r1_7',
    row: 0,
    col: 7,
    x: 978,
    y: 365,
    w: 116,
    h: 116,
    bars: [14, 15],
    stem: StemDef(x: 978, len: 250),
  ),
  KeyDef(
    id: 'r1_8',
    row: 0,
    col: 8,
    x: 1106,
    y: 365,
    w: 116,
    h: 116,
    bars: [16, 'R1'],
    stem: StemDef(
      x: 1095,
      len: 142,
      knuckle: KnuckleDef(x: 1084, y: 542, w: 22),
    ),
  ),
  KeyDef(
    id: 'r1_9',
    row: 0,
    col: 9,
    x: 1233,
    y: 365,
    w: 116,
    h: 116,
    bars: ['R0'],
    stem: StemDef(
      x: 1233,
      len: 112,
      knuckle: KnuckleDef(x: 1222, y: 474, w: 21),
    ),
  ),

  // Row 2 (y = 500)
  KeyDef(
    id: 'r2_0',
    row: 1,
    col: 0,
    x: 152,
    y: 500,
    w: 116,
    h: 116,
    bars: ['L0', 'L1'],
    stem: StemDef(x: 152, len: 88),
  ),
  KeyDef(
    id: 'r2_1',
    row: 1,
    col: 1,
    x: 279,
    y: 500,
    w: 116,
    h: 116,
    bars: [0],
    stem: StemDef(x: 279, len: 94),
  ),
  KeyDef(
    id: 'r2_2',
    row: 1,
    col: 2,
    x: 406,
    y: 500,
    w: 116,
    h: 116,
    bars: [3],
    stem: StemDef(x: 406, len: 94),
  ),
  KeyDef(
    id: 'r2_3',
    row: 1,
    col: 3,
    x: 534,
    y: 500,
    w: 116,
    h: 116,
    bars: [5],
    stem: StemDef(x: 534, len: 94),
  ),
  KeyDef(
    id: 'r2_4',
    row: 1,
    col: 4,
    x: 661,
    y: 500,
    w: 116,
    h: 116,
    bars: [8],
    stem: StemDef(x: 661, len: 94),
  ),
  KeyDef(
    id: 'r2_5',
    row: 1,
    col: 5,
    x: 788,
    y: 500,
    w: 116,
    h: 116,
    bars: [11],
    stem: StemDef(x: 788, len: 94),
  ),
  KeyDef(
    id: 'r2_6',
    row: 1,
    col: 6,
    x: 916,
    y: 500,
    w: 116,
    h: 116,
    bars: [13],
    stem: StemDef(x: 916, len: 94),
  ),
  KeyDef(
    id: 'r2_7',
    row: 1,
    col: 7,
    x: 1042,
    y: 500,
    w: 116,
    h: 116,
    bars: [16],
    stem: StemDef(x: 1042, len: 94),
  ),
  KeyDef(
    id: 'r2_8',
    row: 1,
    col: 8,
    x: 1168,
    y: 500,
    w: 116,
    h: 116,
    bars: ['R1', 'R0'],
    stem: StemDef(x: 1168, len: 88),
  ),

  // Row 3 (y = 645)
  KeyDef(
    id: 'shift',
    row: 2,
    col: -1,
    x: 102,
    y: 645,
    w: 176,
    h: 116,
    bars: ['L0'],
    special: KeySpecial.shift,
    pill: true,
    stem: StemDef(x: 146, len: 84),
  ),
  KeyDef(
    id: 'r3_0',
    row: 2,
    col: 0,
    x: 278,
    y: 645,
    w: 116,
    h: 116,
    bars: [0, 1],
    stem: StemDef(x: 278, len: 84),
  ),
  KeyDef(
    id: 'r3_1',
    row: 2,
    col: 1,
    x: 405,
    y: 645,
    w: 116,
    h: 116,
    bars: [2, 3],
    stem: StemDef(x: 405, len: 84),
  ),
  KeyDef(
    id: 'r3_2',
    row: 2,
    col: 2,
    x: 533,
    y: 645,
    w: 116,
    h: 116,
    bars: [5, 6],
    stem: StemDef(x: 533, len: 84),
  ),
  KeyDef(
    id: 'r3_3',
    row: 2,
    col: 3,
    x: 660,
    y: 645,
    w: 116,
    h: 116,
    bars: [8],
    stem: StemDef(x: 660, len: 84),
  ),
  KeyDef(
    id: 'r3_4',
    row: 2,
    col: 4,
    x: 787,
    y: 645,
    w: 116,
    h: 116,
    bars: [10, 11],
    stem: StemDef(x: 787, len: 84),
  ),
  KeyDef(
    id: 'r3_5',
    row: 2,
    col: 5,
    x: 913,
    y: 645,
    w: 116,
    h: 116,
    bars: [13, 14],
    stem: StemDef(x: 913, len: 84),
  ),
  KeyDef(
    id: 'r3_6',
    row: 2,
    col: 6,
    x: 1040,
    y: 645,
    w: 116,
    h: 116,
    bars: [15, 16],
    stem: StemDef(x: 1040, len: 84),
  ),
  KeyDef(
    id: 'backspace',
    row: 2,
    col: 7,
    x: 1212,
    y: 645,
    w: 176,
    h: 116,
    bars: ['R0'],
    special: KeySpecial.backspace,
    isRed: true,
    pill: true,
    stem: StemDef(x: 1170, len: 84),
  ),

  // Row 4 (y = 804)
  KeyDef(
    id: 'mode',
    row: 3,
    col: 0,
    x: 102,
    y: 804,
    w: 178,
    h: 114,
    bars: ['L0'],
    special: KeySpecial.mode,
    pill: true,
  ),
  KeyDef(
    id: 'comma',
    row: 3,
    col: 1,
    x: 255,
    y: 804,
    w: 104,
    h: 114,
    bars: ['L1'],
    stem: StemDef(x: 255, len: 60),
  ),
  KeyDef(
    id: 'emoji',
    row: 3,
    col: 2,
    x: 375,
    y: 804,
    w: 104,
    h: 114,
    bars: [0],
    special: KeySpecial.emoji,
    stem: StemDef(x: 375, len: 60),
  ),
  KeyDef(
    id: 'space',
    row: 3,
    col: 3,
    x: 660,
    y: 804,
    w: 430,
    h: 114,
    bars: ['SPACE'],
    special: KeySpecial.space,
    pill: true,
    heavy: true,
  ),
  KeyDef(
    id: 'dot',
    row: 3,
    col: 4,
    x: 945,
    y: 804,
    w: 104,
    h: 114,
    bars: [16],
    stem: StemDef(x: 945, len: 60),
  ),
  KeyDef(
    id: 'return',
    row: 3,
    col: 5,
    x: 1145,
    y: 804,
    w: 280,
    h: 114,
    bars: ['R1', 'R0'],
    special: KeySpecial.returnKey,
    pill: true,
    heavy: true,
  ),
  // Search key directly below Return: same pill, lever bars, heavy
  // movement and sound as Return, sends the search action.
  KeyDef(id: 'search', row: 4, col: 5, x: 1145, y: 950, w: 280, h: 114, bars: ['R1', 'R0'], special: KeySpecial.returnKey, pill: true, heavy: true),
];

/// Arabic geometry: exact standard rows (11 / 11 / 10) as proper
/// porcelain keys with the same raised metal levers (bars + stems),
/// press movement and sounds as every other key.
/// Standard keyboard arrangement (like Gboard): one even 132u column
/// grid filling the full width, 8u edge clearance, shift/backspace and
/// mode/return 1.5 columns, comma/emoji/dot 1 column and a wide space
/// bar. Only centres/widths move; levers, stems, movement and sounds
/// are the measured typewriter ones, shifted with their key.
KeyDef _moved(KeyDef k, double x, double w) {
  final dx = x - k.x;
  final s = k.stem;
  return KeyDef(
    id: k.id, row: k.row, col: k.col, x: x, y: k.y, w: w, h: k.h,
    bars: k.bars, special: k.special, pill: k.pill, isRed: k.isRed,
    heavy: k.heavy,
    stem: s == null
        ? null
        : StemDef(
            x: s.x + dx,
            len: s.len,
            knuckle: s.knuckle == null
                ? null
                : KnuckleDef(
                    x: s.knuckle!.x + dx,
                    y: s.knuckle!.y,
                    w: s.knuckle!.w,
                  ),
          ),
  );
}
double _stdX(KeyDef k) => k.row == 0
    ? 66 + 132.0 * k.col
    : k.row == 1
        ? 132 + 132.0 * k.col
        : 264 + 132.0 * k.col;
final List<KeyDef> kStandardKeyDefs = [
  for (final k in kBaseKeyDefs)
    switch (k.id) {
      'shift' => _moved(k, 99, 182),
      'backspace' => _moved(k, 1221, 182),
      'mode' => _moved(k, 99, 182),
      'comma' => _moved(k, 264, 116),
      'emoji' => _moved(k, 396, 116),
      'space' => _moved(k, 726, 512),
      'dot' => _moved(k, 1056, 116),
      'return' => _moved(k, 1221, 182),
      'search' => _moved(k, 1221, 182),
      _ => _moved(k, _stdX(k), 116),
    },
];
bool kArabicGeometry = false; int kSymbolsGeometry = 0; // 0 none, 1 English symbols, 2 Arabic symbols
List<KeyDef> get kKeyDefs => kSymbolsGeometry == 2     ? kNumArKeyDefs     : kSymbolsGeometry == 1     ? kNumEnKeyDefs     : kArabicGeometry     ? kArabicKeyDefs     : kStandardKeyDefs; List<KeyDef> _symbolsKeyDefs(bool arabic) => [   for (int i = 0; i < (arabic ? 11 : 10); i++)     KeyDef(       id: 'r1_$i', row: 0, col: i,       x: arabic ? 60.0 + 120.0 * i : 66.0 + 132.0 * i, y: 365,       w: arabic ? 104 : 116, h: 116, bars: [i % 17],       stem: StemDef(x: arabic ? 60.0 + 120.0 * i : 66.0 + 132.0 * i, len: 112),     ),   for (int i = 0; i < 10; i++)     KeyDef(       id: 'r2_$i', row: 1, col: i, x: 66.0 + 132.0 * i, y: 500,       w: 116, h: 116, bars: [(i * 2) % 17],       stem: StemDef(x: 66.0 + 132.0 * i, len: 94),     ),   ...kStandardKeyDefs.where((k) => k.row >= 2), ]; final List<KeyDef> kNumEnKeyDefs = _symbolsKeyDefs(false); final List<KeyDef> kNumArKeyDefs = _symbolsKeyDefs(true);
final List<KeyDef> kArabicKeyDefs = [
  for (int i = 0; i < 11; i++)
    KeyDef(
      id: 'r1_$i',
      row: 0,
      col: i,
      x: 60.0 + 120.0 * i,
      y: 365,
      w: 104,
      h: 104,
      bars: [i % 17],
      stem: StemDef(x: 60.0 + 120.0 * i, len: 112),
    ),
  for (int i = 0; i < 11; i++)
    KeyDef(
      id: 'r2_$i',
      row: 1,
      col: i,
      x: 60.0 + 120.0 * i,
      y: 500,
      w: 104,
      h: 104,
      bars: [(i * 2) % 17],
      stem: StemDef(x: 60.0 + 120.0 * i, len: 94),
    ),
  const KeyDef(
    id: 'shift',
    row: 2,
    col: -1,
    x: 55,
    y: 645,
    w: 104,
    h: 104,
    bars: ['L0'],
    special: KeySpecial.shift,
    pill: true,
    stem: StemDef(x: 55, len: 84),
  ),
  for (int i = 0; i < 10; i++)
    KeyDef(
      id: 'r3_$i',
      row: 2,
      col: i,
      x: 165.0 + 110.0 * i,
      y: 645,
      w: 96,
      h: 104,
      bars: [(i * 2 + 1) % 17],
      stem: StemDef(x: 165.0 + 110.0 * i, len: 84),
    ),
  const KeyDef(
    id: 'backspace',
    row: 2,
    col: 10,
    x: 1265,
    y: 645,
    w: 104,
    h: 104,
    bars: ['R0'],
    special: KeySpecial.backspace,
    isRed: true,
    pill: true,
    stem: StemDef(x: 1265, len: 84),
  ),
  // Bottom row: same standard grid as English.
  ...kStandardKeyDefs.where((k) => k.row >= 3),
];
