#include "global.h"

s32 GetFormatCodeArgLength(const u8 *text) {
    s32 code = text[1];

    if (!REGION_JP && text[0] == '@') {
        switch (code) {
            case '1':
            case '2':
            case '3':
            case '4':
            case '5':
            case '6':
            case '7':
                return 2;
        }
    }
    if (text[0] != '$') return 0;
    switch (code) {
        case 'c':
            return 6;
        case 'm':
            return 7;
        case 'P':
        case 'S':
        case 'l':
        case 'p':
        case 's':
            return 4;
        case 'C':
        case 'y':
            return 3;
        case '$':
        case 'L':
        case 'Y':
        case 't':
            return 2;
        default:
            return 1;
    }
}
