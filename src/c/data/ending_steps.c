#include "global.h"
#include "game/steps.h"
#include "structs/LinkQueue.h"

u16 ShowCreditsOpening(void);
u16 ShowCreditsStaff(void);
u16 ScrollCreditsThanks(void);
u16 ScrollCreditsProducers(void);
u16 LoadCongratulations(void);
u16 AnimateCongratulations(void);
u16 TurnEndingCard(void);
u16 ShowEndingKuriboh(void);
u16 JumpEndingKuriboh(void);
u16 CircleEndingKuriboh(void);
u16 LoadEndingCard(void);
u16 FadeInEnding(void);
u16 RunEndingParts(void);
u16 FadeOutEnding(void);
u16 CloseEnding(void);

/* RunEndingCredits */
const StepFunc ending_credits_steps[] = {
    ShowCreditsOpening, ShowCreditsStaff, ScrollCreditsThanks, ScrollCreditsProducers, NULL,
};

/* RunEndingCongratulations */
const StepFunc ending_congratulations_steps[] = {
    LoadCongratulations,
    AnimateCongratulations,
    TurnEndingCard,
    NULL,
};

/* RunEndingCard */
const StepFunc ending_card_steps[] = {
    ShowEndingKuriboh,
    JumpEndingKuriboh,
    CircleEndingKuriboh,
    NULL,
};

/* RunEnding */
const StepFunc ending_steps[] = {
    LoadEndingCard, FadeInEnding, RunEndingParts, FadeOutEnding, CloseEnding, NULL,
};

const u16 empty_link_record[] = {LINK_RECORD_EMPTY | 2, 0, 0, 0, 0, 0, 0};

const u16 repeated_link_record[] = {LINK_RECORD_REPEATED | 2, 0, 0, 0, 0, 0, 0};

const u16 resend_link_record[] = {LINK_RECORD_RESEND | 2, 0, 0, 0, 0, 0, 0, 0};
