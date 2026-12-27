#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

s32 OpenCardDescriptionPopup(void);
void ScrollCardTextUp(void);
void ScrollCardTextDown(void);
u16 ClosePackListBox(void);

/* opens, scrolls until R is let go, closes */
void RunOpenedCardText(void) {
    switch (PackOpening.card_action_step) {
        case 0:
            if (OpenCardDescriptionPopup()) PackOpening.card_action_step = 2;
            break;
        case 2: {
            s32 line = CardListScreen.text_line;
            if (SysState.keys_pressed & KEY_UP && line != 0) ScrollCardTextUp();
            if (SysState.keys_pressed & KEY_DOWN && line + 12 < CardListScreen.text_lines)
                ScrollCardTextDown();
            if (!(SysState.keys_held & KEY_R)) PackOpening.card_action_step = 4;
            break;
        }
        case 4:
            if (ClosePackListBox()) PackOpening.card_action_step = 0;
            break;
    }
}
