#include "global.h"
#include "structs/PdaSettings.h"
#include "structs/SaveData.h"

void CopyOptionsToPdaSettings(void) {
    PdaSettings.animation_speed = SAVE_ANIMATION_SPEED;
    PdaSettings.confirm_activation = SAVE_CONFIRM_ACTIVATION;
    PdaSettings.option_0_6 = SAVE_OPTION_0_6;
    PdaSettings.show_cut_ins = SAVE_SHOW_CUT_INS;
    PdaSettings.japanese_names = SAVE_JAPANESE_NAMES;
}
