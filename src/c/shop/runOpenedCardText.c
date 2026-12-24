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
    switch (PackOpening.unk_17AC) {
        case 0:
            if (OpenCardDescriptionPopup()) PackOpening.unk_17AC = 2;
            break;
        case 2: {
            s32 line = CardListScreen.text_line;
            if (SysState.keys_pressed & KEY_UP && line != 0) ScrollCardTextUp();
            if (SysState.keys_pressed & KEY_DOWN && line + 12 < CardListScreen.text_lines)
                ScrollCardTextDown();
            if (!(SysState.keys_held & KEY_R)) PackOpening.unk_17AC = 4;
            break;
        }
        case 4:
            if (ClosePackListBox()) PackOpening.unk_17AC = 0;
            break;
    }
}
