#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"

extern struct
{
    u8 unk_0[8];
    u32 screen;
} DuelStateScreen asm("DuelState");
u16 F_0807D24C(u32 screen);
u16 ShowDeckShuffleLayout0(u32 player);
u16 F_0807DB50(u32 player);
u16 F_0807DBD4(u32 card);

u32 F_0807DC64(void) {
    switch (DuelStateScreen.screen) {
        case 1:
        case 2:
            return F_0807D24C((u8)DuelStateScreen.screen);
        case 4:
        case 5:
            return ShowDeckShuffleLayout0(ACTION_PLAYER());
        case 6:
        case 7:
            return F_0807DB50(ACTION_PLAYER());
        case 3:
            return F_0807DBD4(ActionQueue.current.params[0]);
    }
    return 1;
}
