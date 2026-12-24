#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScriptedDuel.h"

/* for the script; RestoreAnimationOptions sets them again */
void TurnOffAnimationOptions(void) {
    ScriptedDuel.animation_speed = SAVE_ANIMATION_SPEED;
    SAVE_ANIMATION_SPEED = 0;
    ScriptedDuel.simple_battle = SAVE_SIMPLE_BATTLE;
    SAVE_SIMPLE_BATTLE = 0;
}
