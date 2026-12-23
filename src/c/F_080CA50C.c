#include "global.h"
#include "structs/TextState.h"

u16 GetFlag(u16 flag);

struct Unk080CA50C
{
    u16 unk_0;
    u16 unk_2;
    u16 unk_4;
};

u32 F_080CA50C(u16 index) {
    u32 result = 0;

    switch (index) {
        case 0:
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
            result = index;
            break;
        case 8:
            result = 12;
            break;
        case 9:
            result = 13;
            break;
        case 10:
            result = 14;
            break;
        case 11:
            result = 15;
            break;
        case 12:
            result = 17;
            break;
        case 13:
            result = GetFlag(10) ? 19 : 20;
            break;
        case 14:
            result = 21;
            break;
    }
    return result;
}

/* the orders a list can be sorted in */
s32 F_080CA5AC(const struct Unk080CA50C *a, const struct Unk080CA50C *b) {
    return a->unk_0 - b->unk_0;
}

s32 F_080CA5B8(const struct Unk080CA50C *a, const struct Unk080CA50C *b) {
    return b->unk_4 - a->unk_4;
}

s32 F_080CA5C4(const struct Unk080CA50C *a, const struct Unk080CA50C *b) {
    return b->unk_0 - a->unk_0;
}
