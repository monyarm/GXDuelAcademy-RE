#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0_0:1;
    u8 unk_0_1:1;
    u8 unk_1[2];
    u8 unk_3_0:4;
    u16 unk_3_4:8 __attribute__((packed));
} UnkRam_02019DA8;

void PulsePaletteColor(u32, u32, u32);
void DrawListScrollPointer(u32 entry, u32 count);
void F_080B6710(void);
void F_080B8BA8(void);
void F_080ADC6C(void);
void F_080C1734(void);
void F_080C1788(void);
void F_080B3788(u32 cursor);

/* draws the trunk's sprites: the scroll bar or a box, and the cursor while nothing else has the keys */
void DrawTrunkSprites(void) {
    s32 cursor_shown = 0;

    PulsePaletteColor(1, 10, SysState.vblank_count >> 2);
    switch (UnkRam_02019DA8.unk_3_4) {
        case 0:
        case 2:
            if (!UnkRam_02019DA8.unk_0_1) cursor_shown = 1;
            break;
        case 8:
            DrawListScrollPointer(CardListScreen.unk_18EC,
                                  CardListData.unk_0[0].unk_12C0[CardListData.unk_0[0].unk_70C0_12]);
            break;
        case 7:
            if (CardListScreen.unk_18E4_1) F_080B6710();
            break;
    }
    F_080B8BA8();
    F_080ADC6C();
    F_080C1734();
    F_080C1788();
    if (cursor_shown) F_080B3788(CardListScreen.scroll[CardListData.unk_E188_15].cursor);
}
