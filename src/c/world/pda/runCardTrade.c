#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/CardTrade.h"
#include "structs/ScreenWork.h"

DEFINE_RUN_STEPS(RunCardTrade, card_trade_steps, CardTrade.step, CardTrade.substep = 0)

/* the HBlank interrupt: scrolls BG1 by the value of the line */
void TimedDuelRowHBlank(void) {
    vu16 *scroll = &REG_BG1HOFS;
    u16 *lines = (u16 *)&ScreenWork;

    *scroll = lines[REG_VCOUNT];
}
