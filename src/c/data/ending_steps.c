#include "global.h"
#include "game/steps.h"

u16 F_080DA8FC(void);
u16 F_080DAAF0(void);
u16 F_080DAD7C(void);
u16 F_080DAF24(void);
u16 F_080DB0F0(void);
u16 F_080DB18C(void);
u16 TurnEndingCard(void);
u16 F_080DB4EC(void);
u16 F_080DB540(void);
u16 F_080DB6C0(void);
u16 LoadEndingCard(void);
u16 FadeInEnding(void);
u16 F_080DB9BC(void);
u16 FadeOutEnding(void);
u16 CloseEnding(void);

/* RunEndingCredits */
const StepFunc ending_credits_steps[] = {
    F_080DA8FC, F_080DAAF0, F_080DAD7C, F_080DAF24, NULL,
};

/* RunEndingCongratulations */
const StepFunc ending_congratulations_steps[] = {
    F_080DB0F0,
    F_080DB18C,
    TurnEndingCard,
    NULL,
};

/* RunEndingCard */
const StepFunc ending_card_steps[] = {
    F_080DB4EC,
    F_080DB540,
    F_080DB6C0,
    NULL,
};

/* RunEnding */
const StepFunc ending_steps[] = {
    LoadEndingCard, FadeInEnding, F_080DB9BC, FadeOutEnding, CloseEnding, NULL,
};

/* packets of the link code (SendLinkRecord): SendQueuedLinkRecord sends the first, F_080DC120 the others */
const u16 table_17F3B08[] = {61442, 0, 0, 0, 0, 0, 0};

const u16 table_17F3B16[] = {53250, 0, 0, 0, 0, 0, 0};

const u16 table_17F3B24[] = {57346, 0, 0, 0, 0, 0, 0, 0};
