#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

s32 OpenCardDescriptionPopup(void);
void F_080B6BC8(void);
void F_080B6C14(void);
u16 ClosePackListBox(void);

/* the text of a card of the opened pack: opens, scrolls until R is let go, closes */
void F_080D3AF4(void) {
    switch (PackOpening.unk_17AC) {
        case 0:
            if (OpenCardDescriptionPopup()) PackOpening.unk_17AC = 2;
            break;
        case 2: {
            s32 line = CardListScreen.unk_18E8;
            if (SysState.keys_pressed & KEY_UP && line != 0) F_080B6BC8();
            if (SysState.keys_pressed & KEY_DOWN && line + 12 < CardListScreen.unk_18E6) F_080B6C14();
            if (!(SysState.keys_held & KEY_R)) PackOpening.unk_17AC = 4;
            break;
        }
        case 4:
            if (ClosePackListBox()) PackOpening.unk_17AC = 0;
            break;
    }
}
