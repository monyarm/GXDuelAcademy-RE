#include "global.h"
#include "game/gfx.h"
#include "structs/PdaSettings.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

void CopyPdaSettingsToOptions(void) {
    SAVE_OPTIONS.animation_speed = PdaSettings.animation_speed;
    SAVE_OPTIONS.confirm_activation = PdaSettings.confirm_activation;
    SAVE_OPTIONS.simple_battle = PdaSettings.simple_battle;
    SAVE_OPTIONS.show_cut_ins = PdaSettings.show_cut_ins;
    if (IS_JAPANESE_ROM()) {
        u8 names = PdaSettings.japanese_names;

        SAVE_OPTIONS.japanese_names = names;
    } else {
        SAVE_OPTIONS.japanese_names = 0;
    }
    UpdateHeadChecksum();
}
