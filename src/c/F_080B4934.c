#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"
void PushCardListCommand(u32, u32, u32, u32);

s32 F_080B4934(void) {
    u32 state = CardListScreen.unk_1818_1;

    if (state == 0 && CardListScreen.unk_180C_9) {
        CardListScreen.unk_180C_10 = 0;
        CardListScreen.unk_180C_9 = 0;
        CardListScreen.unk_180C_18 = 0;
        CardListScreen.unk_180C_11 = 0;
        PushCardListCommand(1, 0, 0, 0);
        if (CardListScreen.unk_180C_0) PlaySfx(3);
        else PlaySfx(2);
        return 1;
    }
    return 0;
}
