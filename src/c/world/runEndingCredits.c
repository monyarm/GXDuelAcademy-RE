#include "global.h"
#include "game/steps.h"
#include "structs/EndingScreen.h"

DEFINE_RUN_ENDING_PART(RunEndingCredits, ending_credits_steps, EndingScreen.line = 0;
                       EndingScreen.blank_lines = 0; EndingScreen.timer = 0)
