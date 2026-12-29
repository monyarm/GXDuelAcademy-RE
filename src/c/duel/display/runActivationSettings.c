#include "global.h"
#include "audio_ids.h"
#include "structs/ScreenWork.h"
#include "game/activation_settings.h"
#include "game/gfx.h"
#include "structs/CardEffectArgs.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound sound);

/* returns 1 when the player leaves the dialog */
s32 RunActivationSettings(void) {
    u16 keys = SysState.keys_pressed;

    switch (ACTIVATION_SETTING_SCREEN->step) {
        case SETTINGS_IDLE:
            DrawActivationSettings();
            if (keys & KEY_UP) {
                if (ACTIVATION_SETTING_SCREEN->cursor_line > 1u)
                    ACTIVATION_SETTING_SCREEN->step = SETTINGS_CURSOR_UP;
                else ACTIVATION_SETTING_SCREEN->step = SETTINGS_LIST_UP;
                if ((s16)--ACTIVATION_SETTING_SCREEN->row < 0)
                    ACTIVATION_SETTING_SCREEN->row = GetActivationSettingCount() - 1;
                PlaySfx(SOUND_CURSOR);
            }
            if (keys & KEY_DOWN) {
                if (ACTIVATION_SETTING_SCREEN->cursor_line <= 2u)
                    ACTIVATION_SETTING_SCREEN->step = SETTINGS_CURSOR_DOWN;
                else ACTIVATION_SETTING_SCREEN->step = SETTINGS_LIST_DOWN;
                if (++ACTIVATION_SETTING_SCREEN->row >= GetActivationSettingCount())
                    ACTIVATION_SETTING_SCREEN->row = 0;
                PlaySfx(SOUND_CURSOR);
            }
            if (keys & KEY_A) {
                u32 event = MASK_BIT(activation_setting_events[ACTIVATION_SETTING_SCREEN->row]);

                if (ACTIVATION_SETTING_SCREEN->allowed & event) ACTIVATION_SETTING_SCREEN->settings ^= event;
            }
            if (keys & KEY_R) {
                ACTIVATION_SETTING_SCREEN->settings |= GetCardEffectFlags(ACTIVATION_SETTING_SCREEN->card);
                if (!ActsInDamageStep(ACTIVATION_SETTING_SCREEN->card)) {
                    ACTIVATION_SETTING_SCREEN->settings &=
                        ~MASK_BIT(CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION);
                    ACTIVATION_SETTING_SCREEN->settings &= ~MASK_BIT(CARD_EFFECT_EVENT_18);
                }
            }
            if (keys & KEY_L) ACTIVATION_SETTING_SCREEN->settings = GetActivationSettingFlags();
            if (keys & KEY_B) {
                REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1 | DISPCNT_WINOBJ);
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                PlaySfx(SOUND_CANCEL);
                return 1;
            }
            break;
        case SETTINGS_CURSOR_UP:
            DrawActivationSettings();
            if (++ACTIVATION_SETTING_SCREEN->frames > 3) {
                ACTIVATION_SETTING_SCREEN->cursor_line--;
                ACTIVATION_SETTING_SCREEN->frames = 0;
                ACTIVATION_SETTING_SCREEN->step = SETTINGS_IDLE;
                REG_WIN0V = HALFWORD(SETTING_CURSOR_Y + 32, SETTING_CURSOR_Y);
            }
            break;
        case SETTINGS_CURSOR_DOWN:
            DrawActivationSettings();
            if (++ACTIVATION_SETTING_SCREEN->frames > 3) {
                ACTIVATION_SETTING_SCREEN->cursor_line++;
                ACTIVATION_SETTING_SCREEN->frames = 0;
                ACTIVATION_SETTING_SCREEN->step = SETTINGS_IDLE;
                REG_WIN0V = HALFWORD(SETTING_CURSOR_Y + 32, SETTING_CURSOR_Y);
            }
            break;
        case SETTINGS_LIST_UP:
            if (ACTIVATION_SETTING_SCREEN->scroll_y == 0) ACTIVATION_SETTING_SCREEN->scroll_y = 256;
            ACTIVATION_SETTING_SCREEN->scroll_y -= 8;
            if (++ACTIVATION_SETTING_SCREEN->frames > 3) {
                u16 row = ACTIVATION_SETTING_SCREEN->row;

                /* the BG map has room for 8 rows; the new one goes above those shown */
                ACTIVATION_SETTING_SCREEN->row = ACTIVATION_SETTING_SCREEN->scroll_y / 32 - 1;
                if ((s16)ACTIVATION_SETTING_SCREEN->row < 0) ACTIVATION_SETTING_SCREEN->row += 8;
                DrawActivationSettingRow(row - 2);
                ACTIVATION_SETTING_SCREEN->row = row;
                ACTIVATION_SETTING_SCREEN->frames = 0;
                ACTIVATION_SETTING_SCREEN->step = SETTINGS_IDLE;
            }
            DrawActivationSettings();
            break;
        case SETTINGS_LIST_DOWN:
            if (ACTIVATION_SETTING_SCREEN->scroll_y == 256) ACTIVATION_SETTING_SCREEN->scroll_y = 0;
            ACTIVATION_SETTING_SCREEN->scroll_y += 8;
            if (++ACTIVATION_SETTING_SCREEN->frames > 3) {
                u16 row = ACTIVATION_SETTING_SCREEN->row;

                ACTIVATION_SETTING_SCREEN->row = ACTIVATION_SETTING_SCREEN->scroll_y / 32 + 4;
                if (ACTIVATION_SETTING_SCREEN->row > 7) ACTIVATION_SETTING_SCREEN->row -= 8;
                DrawActivationSettingRow(row + 1);
                ACTIVATION_SETTING_SCREEN->row = row;
                ACTIVATION_SETTING_SCREEN->frames = 0;
                ACTIVATION_SETTING_SCREEN->step = SETTINGS_IDLE;
            }
            DrawActivationSettings();
            break;
    }
    return 0;
}
