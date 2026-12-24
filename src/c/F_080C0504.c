#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

s32 OpenCardDescriptionPopup(void);
void F_080B6BC8(void);
void F_080B6C14(void);
u16 CloseTrunkBox(void);

/* the box over the trunk while R is held: up and down scroll its 12 rows */
void F_080C0504(void) {
    switch (TrunkScreen.box_step) {
        case 0:
            if (OpenCardDescriptionPopup()) TrunkScreen.box_step = 2;
            break;
        case 2: {
            u16 top = CardListScreen.unk_18E8;

            if (SysState.keys_pressed & KEY_UP && top != 0) F_080B6BC8();
            if (SysState.keys_pressed & KEY_DOWN && top + 12 < CardListScreen.unk_18E6) F_080B6C14();
            if (!(SysState.keys_held & KEY_R)) TrunkScreen.box_step = 4;
            break;
        }
        case 4:
            if (CloseTrunkBox()) TrunkScreen.box_step = 0;
            break;
    }
}
