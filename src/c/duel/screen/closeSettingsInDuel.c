#include "global.h"

s32 CloseSettingsInDuel(void) {
    s32 v0;
    if (FadeOutSettingsScreen() == 0) {
        v0 = 0;
    } else {
        CloseSettingsScreen();
        v0 = 1;
    }
    return v0;
}
