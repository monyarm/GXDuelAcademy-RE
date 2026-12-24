#include "global.h"
#include "structs/CardListScreen.h"

void GoToNextListEntry(u32);

s32 F_080873AC(void) {
    struct CardListScreen *screen = &CardListScreen;

    switch (screen->unk_1818_1) {
        case 0:
            if (screen->unk_180C_10) {
                screen->unk_180C_10 = 0;
                screen->unk_180C_9 = 0;
                screen->unk_180C_18 = 0;
                screen->unk_180C_11 = 0;
                GoToNextListEntry(1);
            }
            return 1;
    }
    return 0;
}
