#include "global.h"
#include "game/steps.h"

u16 FadeInCardList(void);
u16 RunDuelCardListScreen(void);
u16 FadeOutCardList(void);
u16 CloseCardList(void);

/* x of the digits of the turn timer (DrawTurnTimer): M:SS, one pair per digit group */
const u16 turn_timer_x[] = {210, 217, 222, 229, 234, 0};

/* RunDuelCardList, which sets the list up as step 0 */
const StepFunc duel_card_list_steps[] = {
    NULL, FadeInCardList, RunDuelCardListScreen, FadeOutCardList, CloseCardList, NULL,
};

/* of the icon of each enum CardCommand */
const u8 card_command_palettes[] = {0, 5, 4, 2, 6, 4, 6, 5, 6, 5, 4, 5, 4, 6, 0, 0};
