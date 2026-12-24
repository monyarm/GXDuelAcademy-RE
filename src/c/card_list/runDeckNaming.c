#include "global.h"
#include "game/card_list.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

s32 F_080A88AC(void);
s32 F_080A8810(void);
void F_080A8820(u8 *name);
s32 F_080A88FC(void);
s32 F_080A9458(void);
s32 F_080A947C(void);
s32 F_080A94DC(void);
s32 F_080A94A0(u8 *name);
void F_080BA09C(void);
u16 F_080ACBE0(u32 deck);
void DrawCardListSprites(void);
s32 F_080B056C(void);
s32 FadeOut(u32 frames);

/* runs the screen that names a deck and comes back to the deck list */
s32 RunDeckNaming(void) {
    switch (CardListScreen.unk_1901) {
        case 0:
            if (!FadeOut(SAVE_ANIMATION_SPEED + 1)) break;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            F_080A88AC();
            F_080A8810();
            F_080A8820((u8 *)SaveData.decks[CardListScreen.deck].name);
            CardListScreen.unk_1901 = 1;
            break;
        case 1:
            if (F_080A88FC()) CardListScreen.unk_1901 = 2;
            return 1;
        case 2:
            if (F_080A9458()) CardListScreen.unk_1901 = 3;
            return 1;
        case 3:
            if (F_080A947C()) {
                F_080A94DC();
                F_080A94A0((u8 *)SaveData.decks[CardListScreen.deck].name);
                F_080BA09C();
                while (!F_080ACBE0(CardListScreen.deck));
                CardListScreen.unk_1901 = 4;
                DrawCardListSprites();
            }
            return 1;
        case 4:
            if (F_080B056C()) {
                CardListScreen.unk_1901 = 0;
                CardListScreen.unk_1902 = 0;
                CardListScreen.unk_1818_1 = 11;
                CardListQueue.unk_0_1 = 0;
                CardListQueue.end = 0;
                CardListQueue.first = 0;
            }
            return 1;
    }
    return 0;
}
