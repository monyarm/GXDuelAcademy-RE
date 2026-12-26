#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

u32 ParseDecimalDigits(const u8 *text, u32 digits);

/* the length of a # code in a dialogue's text; "#>n" also has the argument of the dialogue's function n */
s32 HandleHashFormatCodes(const u8 *text) {
    struct Dialogue *dialogue = SysState.dialogue;
    u8 code = text[1];

    if (dialogue == NULL) return 0;
    if (text[0] != '#') return 0;
    switch (code) {
        case '#':
        case 'e':
        case 'k':
        case 'n':
        case 'r':
            return 2;
        case '>':
            return dialogue->function_args[ParseDecimalDigits(text + 2, 1)] + 3;
        default:
            return 1;
    }
}
