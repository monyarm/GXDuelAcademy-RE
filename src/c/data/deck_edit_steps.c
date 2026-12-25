#include "global.h"
#include "game/steps.h"

u16 FadeInCardList(void);
u16 RunTutorialDeckListFrame(void);
u16 FadeOutCardList(void);
u16 CloseCardList(void);

/* RunDeckEditStepsByIndex, RunDeckEditSteps */
const StepFunc deck_edit_steps[] = {
    FadeInCardList, RunTutorialDeckListFrame, FadeOutCardList, CloseCardList, NULL,
};
