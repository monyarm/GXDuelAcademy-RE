#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0[3];
    u8 unk_3_0:4;
    u16 unk_3_4:8 __attribute__((packed));
    u16 unk_4_4:8;
} UnkRam_02019DA8;

void F_080C14DC(void);
void F_080C16EC(u16 frame);

/* the box that says the deck has under 40 cards: it opens, waits for A or B and closes; 1 when closed */
s32 RunSmallDeckBox(void) {
    switch (UnkRam_02019DA8.unk_4_4) {
        case 0:
            F_080C14DC();
            CardListScreen.unk_1902 = 0;
            UnkRam_02019DA8.unk_4_4 = 1;
            break;
        case 1:
            if (++CardListScreen.unk_1902 > 7) UnkRam_02019DA8.unk_4_4 = 2;
            F_080C16EC(CardListScreen.unk_1902);
            break;
        case 2:
            if (SysState.keys_pressed & (KEY_A | KEY_B)) UnkRam_02019DA8.unk_4_4 = 3;
            F_080C16EC(CardListScreen.unk_1902);
            break;
        case 3:
            if (--CardListScreen.unk_1902 == 0) UnkRam_02019DA8.unk_4_4 = 4;
            F_080C16EC(CardListScreen.unk_1902);
            break;
        case 4:
            UnkRam_02019DA8.unk_4_4 = 0;
            UnkRam_02019DA8.unk_3_4 = 12;
            return 1;
    }
    return 0;
}
