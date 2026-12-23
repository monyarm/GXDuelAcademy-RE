#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void PulsePaletteColor(u16 palette, u16 color, u16 time);
void F_080D4788(void);
void F_080B8AA4(void);
void DrawListScrollPointer(u16 entry, u16 count);
void F_080B6710(void);
void F_080B86A8(u32);
void F_080B8578(void);
void F_080B8548(void);
void F_080D51D8(void);
void F_080B8BA8(void);
void F_080ADC6C(void);
void F_080D5180(u32 row);
void F_080D53B8(void);

/* draws the sprites of the pack-opening screen's card list */
void DrawPackOpeningList(void) {
    s32 arrows = 0, cursor = 0;

    PulsePaletteColor(1, 10, SysState.vblank_count >> 2);
    F_080D4788();
    switch (PackOpening.unk_17A4_9) {
        case 1:
            F_080B8AA4();
            break;
        case 0:
        case 9:
            arrows = !PackOpening.unk_17A4_0;
        case 2:
            cursor = 1;
            break;
        case 8:
            DrawListScrollPointer(CardListScreen.unk_18EC,
                                  CardListData.unk_0[0].unk_12C0[CardListData.unk_0[0].unk_70C0_12]);
            break;
        case 7:
            if (CardListScreen.unk_18E4_1) F_080B6710();
            break;
    }
    F_080B86A8(PackOpening.unk_17A4_9 == 1);
    F_080B8578();
    F_080B8548();
    F_080D51D8();
    F_080B8BA8();
    F_080ADC6C();
    if (cursor) F_080D5180(CardListScreen.scroll[CardListData.unk_E188_15].cursor);
    if (arrows) F_080D53B8();
}
