#include "global.h"
#include "game/duel.h"
#include "sheets.h"
#include "game/gfx.h"
#include "structs/ActionQueue.h"
#include "structs/BattleState.h"
#include "structs/DuelFieldState.h"

void LoadSmallBattleCard(u32 player, u8 location);

/* the two cards of a battle, or the attacker alone in a direct attack */
void OpenBattleCardDisplay(u8 mine, u8 theirs) {
    LOAD_SHEET(OBJ_TILE_ADDRESS(512), ui_card_info_frame_small);
    LOAD_SHEET(OBJ_TILE_ADDRESS(448), ui_duel_lp_digits);
    if (!(ActionQueue.current.id & ACTION_PLAYER_1) || !BattleState.direct_attack)
        LoadSmallBattleCard(0, mine);
    if ((ActionQueue.current.id & ACTION_PLAYER_1) || !BattleState.direct_attack)
        LoadSmallBattleCard(1, theirs);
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
