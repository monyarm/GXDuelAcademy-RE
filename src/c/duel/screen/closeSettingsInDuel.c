#include "global.h"

s32 CloseSettingsInDuel(void) {
    s32 closed;
    if (FadeOutSettingsScreen() == 0) {
        closed = 0;
    } else {
        CloseSettingsScreen();
        closed = 1;
    }
    return closed;
}
