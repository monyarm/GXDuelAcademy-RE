#include "global.h"
#include "structs/DuelState.h"

u32 CloseActivationSettings(void);

u16 CloseActivationSettingsInDuel(void) {
    return CloseActivationSettings();
}

/* nothing calls this */
s32 HideActivationSettings(void) {
    DuelState.settings_open = 0;
    return 1;
}
