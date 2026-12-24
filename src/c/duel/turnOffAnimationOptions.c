#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScriptedDuel.h"

/* for the script; RestoreAnimationOptions sets them again */
void TurnOffAnimationOptions(void) {
    ScriptedDuel.animation_speed = SAVE_ANIMATION_SPEED;
    SAVE_ANIMATION_SPEED = 0;
    ScriptedDuel.option_0_6 = SAVE_OPTION_0_6;
    SAVE_OPTION_0_6 = 0;
}
