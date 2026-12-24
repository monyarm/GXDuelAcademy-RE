#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"

void OpenBattlePicture(u8 mine, u8 theirs);
void OpenBattleCardDisplay(u8 mine, u8 theirs);

s32 OpenBattleDisplay(u8 mine, u8 theirs) {
    DuelFieldState.battle_cards[0] = mine;
    DuelFieldState.battle_cards[1] = theirs;
    if (SAVE_SIMPLE_BATTLE) OpenBattleCardDisplay(mine, theirs);
    else OpenBattlePicture(mine, theirs);
}
