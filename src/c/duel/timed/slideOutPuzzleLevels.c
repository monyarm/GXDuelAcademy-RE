#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"
#include "game/slide.h"

DEFINE_SLIDE_OUT(SlideOutPuzzleLevels, TimedDuelScreen.slide,
                 F_080C873C(TimedDuelScreen.chosen_entry, TimedDuelScreen.slide, &ScreenWork))
