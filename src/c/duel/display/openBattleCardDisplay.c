#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"
#include "structs/ActionQueue.h"
#include "structs/BattleState.h"
#include "structs/DuelFieldState.h"

void LoadDuelParticipantCardDisplay(u32 player, u8 location);
extern const u8 ui_card_info_frame_small[], ui_duel_lp_digits[];

/* opens the display of the two cards of a battle, or of the attacker alone in a direct attack */
void OpenBattleCardDisplay(u8 mine, u8 theirs) {
    LoadTiles2D(&OBJ_VRAM[0x4000], ui_card_info_frame_small, 8, 8);
    LoadTiles2D(&OBJ_VRAM[0x3800], ui_duel_lp_digits, 26, 2);
    if (!(ActionQueue.current.id & 0x8000) || !BattleState.unk_0_0) LoadDuelParticipantCardDisplay(0, mine);
    if ((ActionQueue.current.id & 0x8000) || !BattleState.unk_0_0) LoadDuelParticipantCardDisplay(1, theirs);
    DuelFieldState.unk_0_17 = 0;
    DuelFieldState.unk_A = 0;
    REG_WIN0H = 240;
    REG_WIN0V = 0x2060;
    REG_WININ = 0x3F;
    REG_WINOUT = 0x1F;
    REG_BLDCNT = 0xCE;
    REG_BLDY = 8;
    REG_DISPCNT |= DISPCNT_WIN0;
    DuelFieldState.flags |= 0x40;
}
