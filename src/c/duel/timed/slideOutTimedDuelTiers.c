#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"
#include "game/slide.h"

DEFINE_SLIDE_OUT(SlideOutTimedDuelTiers, TIMED_DUEL_SELECT->slide,
                 F_080C873C(TIMED_DUEL_SELECT->chosen_tier, TIMED_DUEL_SELECT->slide, &ScreenWork))
