#include "global.h"
#include "strings/text_pool.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void DialogFormatSetup(u32, u32, u32);
s32 DialogUpdateAndCheckBusy(void);
void F_080C9B28(void);

#define SELECT (*(struct TimedDuelSelect *)&TimedDuelScreen)

/* the rules of the timed duels, over the darkened list */
void TimedDuelRulesPopupSm(void) {
    switch (SELECT.list_substep) {
        case 0:
            REG_BLDCNT = 0xF7;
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
            REG_BLDCNT = 0xF7;
            REG_BLDY = --SELECT.slide & 0xFFFF;
            if (SELECT.slide == 0) {
                REG_BLDCNT = 0;
                REG_BLDY = 0;
                SELECT.list_substep = 0;
                SELECT.rules_open = 0;
            }
            break;
    }
    F_080C9B28();
}
