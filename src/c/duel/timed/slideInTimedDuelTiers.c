#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"
#include "game/slide.h"

DEFINE_SLIDE_IN(SlideInTimedDuelTiers, TIMED_DUEL_SELECT->slide,
                SlideOutFiveRows(TIMED_DUEL_SELECT->chosen_tier, TIMED_DUEL_SELECT->slide, &ScreenWork))
