#include "global.h"
#include "structs/PdaSettings.h"
#include "audio_ids.h"
#include "game/pda_settings.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound sound);
void DrawPdaSettings(void);
void CopyPdaSettingsToOptions(void);

#define SET(field)                    \
    if (PdaSettings.field != value) { \
        PdaSettings.field = value;    \
        PlaySfx(SOUND_CURSOR);        \
    }

/* the keys of the settings page; 1 once it is left. A keeps the changes, B does not */
s32 UpdatePdaSettings(void) {
    s32 changed = 0;
    s32 value = 0;

    if (SysState.keys_pressed & KEY_UP && PdaSettings.row != 0) {
        PdaSettings.row--;
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if ((s32)PdaSettings.row <= (IS_JAPANESE_ROM() ? 3 : 2)) {
            PdaSettings.row++;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_LEFT) {
        if (PdaSettings.row == SETTING_ANIMATION_SPEED) {
            if (PdaSettings.animation_speed != 0) {
                PdaSettings.animation_speed--;
                PlaySfx(SOUND_CURSOR);
            }
        } else {
            changed = 1;
            value = 1;
        }
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        if (PdaSettings.row == SETTING_ANIMATION_SPEED) {
            if (PdaSettings.animation_speed < 3u) {
                PdaSettings.animation_speed++;
                PlaySfx(SOUND_CURSOR);
            }
        } else {
            changed = 1;
            value = 0;
        }
    }
    if (changed) {
        switch (PdaSettings.row) {
            case SETTING_CONFIRM_ACTIVATION:
                SET(confirm_activation)
                break;
            case SETTING_SIMPLE_BATTLE:
                SET(simple_battle)
                break;
            case SETTING_CUT_INS:
                SET(show_cut_ins)
                break;
            case SETTING_CARD_NAMES:
                SET(japanese_names)
                break;
        }
    }
    DrawPdaSettings();
    if (SysState.keys_pressed & KEY_A) {
        CopyPdaSettingsToOptions();
        PlaySfx(SOUND_CONFIRM);
        return 1;
    }
    if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}
