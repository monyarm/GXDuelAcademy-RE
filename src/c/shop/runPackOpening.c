#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/PackOpening.h"

DEFINE_RUN_STEPS(RunPackOpening, pack_opening_steps, PackOpening.step, PackOpening.animation_state = 0;
                 PackOpening.animation_timer = 0)
