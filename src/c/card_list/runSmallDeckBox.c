#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

void LoadDeckWarningBox(void);
void RaiseTrunkBox(u16 frame);

/* the box that says the deck has under 40 cards: it opens, waits for A or B and closes; 1 when closed */
s32 RunSmallDeckBox(void) {
    switch (TrunkScreen.box_step) {
        case 0:
            LoadDeckWarningBox();
            CardListScreen.box_frame = 0;
            TrunkScreen.box_step = 1;
            break;
        case 1:
            if (++CardListScreen.box_frame > 7) TrunkScreen.box_step = 2;
            RaiseTrunkBox(CardListScreen.box_frame);
            break;
        case 2:
            if (SysState.keys_pressed & (KEY_A | KEY_B)) TrunkScreen.box_step = 3;
            RaiseTrunkBox(CardListScreen.box_frame);
            break;
        case 3:
            if (--CardListScreen.box_frame == 0) TrunkScreen.box_step = 4;
            RaiseTrunkBox(CardListScreen.box_frame);
            break;
        case 4:
            TrunkScreen.box_step = 0;
            TrunkScreen.step = LIST_MODE_DECK_EDITOR;
            return 1;
    }
    return 0;
}
