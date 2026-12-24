#include "global.h"
#include "game/steps.h"

u16 FadeInCardList(void);
u16 F_080BB4F4(void);
u16 FadeOutCardList(void);
u16 CloseCardList(void);

/* RunDeckEditStepsByIndex, RunDeckEditSteps */
const StepFunc deck_edit_steps[] = {
    FadeInCardList, F_080BB4F4, FadeOutCardList, CloseCardList, NULL,
};
