#include "global.h"

extern const u16 font_codes[];
s32 FindGlyph(u16 code);

/* whether a Shift-JIS character may not start a line: closing punctuation and brackets, small kana, the long
   vowel mark */
s32 IsLineStartForbidden(u16 code) {
    code = font_codes[FindGlyph(code)];
    switch (code) {
        case 0x8141:
        case 0x8142:
        case 0x8145:
        case 0x8148:
        case 0x8149:
        case 0x815B:
        case 0x815D:
        case 0x815E:
        case 0x816A:
        case 0x8176:
        case 0x8178:
        case 0x817A:
        case 0x829F:
        case 0x82A1:
        case 0x82A3:
        case 0x82A5:
        case 0x82A7:
        case 0x82C1:
        case 0x82E1:
        case 0x82E3:
        case 0x82E5:
        case 0x8340:
        case 0x8342:
        case 0x8344:
        case 0x8346:
        case 0x8348:
        case 0x8362:
        case 0x8383:
        case 0x8385:
        case 0x8387:
        case 0x8395:
        case 0x8396:
            return 1;
    }
    return 0;
}
