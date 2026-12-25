#include "global.h"
#include "game/gfx.h"
#include "structs/ActionQueue.h"
#include "structs/BattleState.h"
#include "structs/DuelFieldState.h"

void LoadSmallBattleCard(u32 player, u8 location);
extern const u8 ui_card_info_frame_small[], ui_duel_lp_digits[];

/* the two cards of a battle, or the attacker alone in a direct attack */
void OpenBattleCardDisplay(u8 mine, u8 theirs) {
    LoadTiles2D(&OBJ_VRAM[0x4000], ui_card_info_frame_small, 8, 8);
    LoadTiles2D(&OBJ_VRAM[0x3800], ui_duel_lp_digits, 26, 2);
    if (!(ActionQueue.current.id & 0x8000) || !BattleState.unk_0_0) LoadSmallBattleCard(0, mine);
    if ((ActionQueue.current.id & 0x8000) || !BattleState.unk_0_0) LoadSmallBattleCard(1, theirs);
    DuelFieldState.show_step = 0;
    DuelFieldState.scratch = 0;
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WIN0V = WINDOW_RANGE(32, 96);
    REG_WININ = WINCNT_ALL | WINCNT_BLD;
    REG_WINOUT = WINCNT_ALL;
    REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
    REG_BLDY = 8;
    REG_DISPCNT |= DISPCNT_WIN0;
    DuelFieldState.flags |= FIELD_COVERED;
}
