#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"
#include "game/slide.h"

DEFINE_SLIDE_IN(SlideInPuzzleLevels, TimedDuelScreen.slide,
                SlideOutFiveRows(TimedDuelScreen.chosen_entry, TimedDuelScreen.slide, &ScreenWork))
