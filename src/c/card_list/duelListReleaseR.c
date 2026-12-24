#include "global.h"
#include "game/card_list.h"
#include "structs/CardListScreen.h"

void GoToNextListEntry(u32);

s32 DuelListReleaseR(void) {
    struct CardListScreen *screen = &CardListScreen;

    switch (screen->mode) {
        case LIST_MODE_CARDS:
            if (screen->r_pressed) {
                FORGET_HELD_BUTTONS();
                GoToNextListEntry(1);
            }
            return 1;
    }
    return 0;
}
