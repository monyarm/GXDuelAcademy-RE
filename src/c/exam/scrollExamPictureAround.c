#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

/* scrolls the picture: right, down, back left, and from the start again */
void ScrollExamPictureAround(void) {
    struct Unk1DC *state = SysState.unk_1DC;
    u16 size = state->unk_4C;
    s32 overhang = size - 64;
    s32 x, time;

    if (overhang <= 0) return;
    time = state->picture_scroll + 16;
    x = 0;
    state->picture_scroll = time;
    if (state->picture_scroll > 0x3BF) {
        s32 end, position;
        s32 width;

        if (state->picture_scroll < ((width = size - 48) * 2 + 60) * 16) {
            position = (state->picture_scroll - 0x3C0) >> 5;
            state->unk_52 = x;
            state->unk_54 = position & 0xFF;
            return;
        }
        end = (width * 2 + 120) * 16;
        if (state->picture_scroll < end) {
            state->unk_52 = x;
            state->unk_54 = width;
            return;
        }
        if (state->picture_scroll < width * 64 + 0x780) {
            position = (state->picture_scroll - end) >> 5;
            state->unk_52 = x;
            state->unk_54 = overhang - (position - 16);
            return;
        }
        state->picture_scroll = 0;
    }
    state->unk_52 = x;
    state->unk_54 = x;
}
