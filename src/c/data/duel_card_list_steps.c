#include "global.h"
#include "game/steps.h"

u16 FadeInCardList(void);
u16 F_08087780(void);
u16 FadeOutCardList(void);
u16 CloseCardList(void);

/* x of the digits of the turn timer (F_080861E8): M:SS, one pair per digit group */
const u16 turn_timer_x[] = {210, 217, 222, 229, 234, 0};

/* RunDuelCardList, which sets the list up as step 0 */
const StepFunc duel_card_list_steps[] = {
    NULL, FadeInCardList, F_08087780, FadeOutCardList, CloseCardList, NULL,
};

/* by a phase of _F_08092210; meaning not traced */
const u8 table_17ED9F8[] = {0, 5, 4, 2, 6, 4, 6, 5, 6, 5, 4, 5, 4, 6, 0, 0};
