#include "global.h"
#include "structs/CardListScreen.h"

void PushCardListCommand(u32, u32, u32, u32);

s32 F_080B4C58(void) {
    switch (CardListScreen.unk_1818_1) {
        case 0:
            PushCardListCommand(12, 0, 0, 0);
            return 1;
    }
    return 0;
}
