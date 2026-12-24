#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

s32 OpenCardDescriptionPopup(void);
void ScrollCardTextUp(void);
void ScrollCardTextDown(void);
u16 CloseTrunkBox(void);

/* the box over the trunk while R is held: up and down scroll its 12 rows */
void ScrollTrunkBox(void) {
    switch (TrunkScreen.box_step) {
        case 0:
            if (OpenCardDescriptionPopup()) TrunkScreen.box_step = 2;
            break;
        case 2: {
            u16 top = CardListScreen.text_line;

            if (SysState.keys_pressed & KEY_UP && top != 0) ScrollCardTextUp();
            if (SysState.keys_pressed & KEY_DOWN && top + 12 < CardListScreen.text_lines)
                ScrollCardTextDown();
            if (!(SysState.keys_held & KEY_R)) TrunkScreen.box_step = 4;
            break;
        }
        case 4:
            if (CloseTrunkBox()) TrunkScreen.box_step = 0;
            break;
    }
}
