#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"
#include "game/slide.h"

DEFINE_SLIDE_OUT(SlideOutTimedDuels, TIMED_DUEL_SELECT->slide,
                 SlideInRows(5, 5, TIMED_DUEL_SELECT->slide, &ScreenWork))
