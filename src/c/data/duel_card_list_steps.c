#include "global.h"
#include "game/steps.h"

u16 F_080B056C(void);
u16 F_08087780(void);
u16 F_080B06CC(void);
u16 F_080B06F4(void);

/* x of the digits of the turn timer (F_080861E8): M:SS, one pair per digit group */
const u16 turn_timer_x[] = {210, 217, 222, 229, 234, 0};

/* RunDuelCardList, which sets the list up as step 0 */
const StepFunc duel_card_list_steps[] = {
    NULL, F_080B056C, F_08087780, F_080B06CC, F_080B06F4, NULL,
};

/* by a phase of _F_08092210; meaning not traced */
const u8 table_17ED9F8[] = {0, 5, 4, 2, 6, 4, 6, 5, 6, 5, 4, 5, 4, 6, 0, 0};
