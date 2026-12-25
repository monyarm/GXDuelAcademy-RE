#include "global.h"
#include "strings/text_pool.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void DialogFormatSetup(u32, u32, u32);
s32 DialogUpdateAndCheckBusy(void);
void DrawTimedDuelList(void);

#define SELECT (*(struct TimedDuelSelect *)&TimedDuelScreen)

/* over the darkened list */
void TimedDuelRulesPopupSm(void) {
    switch (SELECT.list_substep) {
        case 0:
            REG_BLDCNT = BLDCNT_BLACK |
                         BLDCNT_TOP(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_OBJ | BLDCNT_BACKDROP);
            REG_BLDY = ++SELECT.slide & 0xFFFF;
            if (SELECT.slide > 11) SELECT.list_substep++;
            break;
        case 1:
            DialogFormatSetup(0, 0xB00, 0x91E);
            SysState.dialogue->text = str_timed_duel_rules;
            REG_DISPCNT |= DISPCNT_BG3;
            SELECT.list_substep++;
            break;
        case 2:
            if (DialogUpdateAndCheckBusy()) {
                REG_DISPCNT &= ~DISPCNT_BG3;
                SELECT.list_substep++;
            }
            break;
        case 3:
            REG_BLDCNT = BLDCNT_BLACK |
                         BLDCNT_TOP(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_OBJ | BLDCNT_BACKDROP);
            REG_BLDY = --SELECT.slide & 0xFFFF;
            if (SELECT.slide == 0) {
                REG_BLDCNT = 0;
                REG_BLDY = 0;
                SELECT.list_substep = 0;
                SELECT.rules_open = 0;
            }
            break;
    }
    DrawTimedDuelList();
}
