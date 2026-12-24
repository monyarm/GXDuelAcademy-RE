#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"

extern struct
{
    u8 unk_0[8];
    u32 screen;
} DuelStateScreen asm("DuelState");
u16 F_0807FC98(u32 screen);
u16 F_080806B0(u32 player);
u16 AnimateOpeningHand(u32 player);
u16 F_080808F0(u32 card);

u32 F_080809C4(void) {
    switch (DuelStateScreen.screen) {
        case 1:
        case 2:
            return F_0807FC98((u8)DuelStateScreen.screen);
        case 4:
        case 5:
            return F_080806B0(ACTION_PLAYER());
        case 6:
        case 7:
            return AnimateOpeningHand(ACTION_PLAYER());
        case 3:
            return F_080808F0(ActionQueue.current.params[0]);
    }
    return 1;
}
