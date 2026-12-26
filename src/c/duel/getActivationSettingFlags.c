#include "global.h"

extern const u16 activation_setting_events[];
s32 GetActivationSettingCount(void);

/* every bit set but those of the events of the activation settings */
s32 GetActivationSettingFlags(void) {
    s32 settings = -1;
    s32 i;

    for (i = 0; i < GetActivationSettingCount(); i++) settings &= ~MASK_BIT(activation_setting_events[i]);
    return settings;
}
