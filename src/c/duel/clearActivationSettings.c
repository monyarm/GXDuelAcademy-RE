#include "global.h"

extern const u16 activation_setting_events[];

/* a settings word without the events of the activation settings */
u32 ClearActivationSettings(u32 settings) {
    u32 i;

    for (i = 0; i < 16; i++) settings &= ~MASK_BIT(activation_setting_events[i]);
    return settings;
}
