#include "global.h"
#include "structs/PdaSettings.h"
#include "structs/SaveData.h"

void CopyOptionsToPdaSettings(void) {
    PdaSettings.animation_speed = SAVE_ANIMATION_SPEED;
    PdaSettings.confirm_activation = SAVE_CONFIRM_ACTIVATION;
    PdaSettings.simple_battle = SAVE_SIMPLE_BATTLE;
    PdaSettings.show_cut_ins = SAVE_SHOW_CUT_INS;
    PdaSettings.japanese_names = SAVE_JAPANESE_NAMES;
}
