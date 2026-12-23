#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

/* scrolls the picture: right, down, back left, and from the start again */
void F_080A4E98(void) {
    struct Unk1DC *state = SysState.unk_1DC;
    u16 size = state->unk_4C;
    s32 overhang = size - 64;
    s32 x, time;

    if (overhang <= 0) return;
    time = state->unk_56 + 16;
    x = 0;
    state->unk_56 = time;
    if (state->unk_56 > 0x3BF) {
        s32 end, position;
        s32 width;

        if (state->unk_56 < ((width = size - 48) * 2 + 60) * 16) {
            position = (state->unk_56 - 0x3C0) >> 5;
            state->unk_52 = x;
            state->unk_54 = position & 0xFF;
            return;
        }
        end = (width * 2 + 120) * 16;
        if (state->unk_56 < end) {
            state->unk_52 = x;
            state->unk_54 = width;
            return;
        }
        if (state->unk_56 < width * 64 + 0x780) {
            position = (state->unk_56 - end) >> 5;
            state->unk_52 = x;
            state->unk_54 = overhang - (position - 16);
            return;
        }
        state->unk_56 = 0;
    }
    state->unk_52 = x;
    state->unk_54 = x;
}
