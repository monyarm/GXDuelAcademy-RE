#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void ScrollRunningText(void);

void UpdateActivationSettings(void) {
    REG_BG0VOFS = ACTIVATION_SETTING_SCREEN->scroll_y;
    REG_BG3VOFS = ACTIVATION_SETTING_SCREEN->scroll_y;
    if (ACTIVATION_SETTING_SCREEN->text_runs && REG_DISPCNT & DISPCNT_WIN0) ScrollRunningText();
    if (ACTIVATION_SETTING_SCREEN->blink) {
        u16 *color = (u16 *)((u8 *)&PLTT + 2);

        if (SysState.vblank_count >> 4 & 1) {
            switch (ACTIVATION_SETTING_SCREEN->blink) {
                case 1:
                    *color = 0x43F;
                    break;
                case 2:
                    *color = 0x7826;
                    break;
                case 3:
                    *color = 0x2BC2;
                    break;
            }
        } else {
            *color = 0;
        }
    }
}
