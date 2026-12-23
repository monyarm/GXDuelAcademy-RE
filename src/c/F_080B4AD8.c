#include "global.h"
#include "structs/CardListScreen.h"

void PushCardListCommand(u32, u32, u32, u32);

s32 F_080B4AD8(void) {
    struct CardListScreen *screen = &CardListScreen;
    u32 menu = screen->unk_1818_1;

    if (menu == 0) {
        if (screen->unk_180C_10 && screen->unk_180C_18++ > 16u) {
            screen->unk_180C_10 = 0;
            screen->unk_180C_9 = 0;
            screen->unk_180C_18 = 0;
            screen->unk_180C_11 = 0;
            PushCardListCommand(13, 0, 0, 0);
        }
        return 1;
    }
    return 0;
}
