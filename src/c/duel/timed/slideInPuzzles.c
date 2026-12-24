#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"
#include "game/slide.h"

DEFINE_SLIDE_IN(SlideInPuzzles, TimedDuelScreen.slide, SlideInRows(6, 3, TimedDuelScreen.slide, &ScreenWork))
