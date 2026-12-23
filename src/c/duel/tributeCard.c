// flags: -O1
#include "global.h"
#include "game/duel.h"

s32 SendCardToGraveyard(s32, s32, u16); /* extern */
s32 ProcessCardActions();               /* extern */
s32 CleanupCardActions();               /* extern */

void TributeCard(s32 arg0, s32 arg1, u16 arg2) {
    CleanupCardActions();
    SendCardToGraveyard(arg1, ((arg0 & 1) << 0xF) | 0x80 | CARD_DESTINATION_GRAVEYARD, arg2);
    ProcessCardActions();
}
