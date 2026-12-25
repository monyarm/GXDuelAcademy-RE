#include "global.h"
#include "game/card_list.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

s32 F_080A88AC(void);
s32 F_080A8810(void);
void F_080A8820(u8 *name);
s32 FadeInNameEntry(void);
s32 F_080A9458(void);
s32 FadeOutNameEntry(void);
s32 CloseNameEntry(void);
s32 CopyEnteredName(u8 *name);
void LoadCardListScreen(void);
u16 ShowDeckList(u32 deck);
void DrawCardListSprites(void);
s32 FadeInCardList(void);
s32 FadeOut(u32 frames);

s32 RunDeckNaming(void) {
    switch (CardListScreen.box_step) {
        case 0:
            if (!FadeOut(SAVE_ANIMATION_SPEED + 1)) break;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            F_080A88AC();
            F_080A8810();
            F_080A8820((u8 *)SaveData.decks[CardListScreen.deck].name);
            CardListScreen.box_step = 1;
            break;
        case 1:
            if (FadeInNameEntry()) CardListScreen.box_step = 2;
            return 1;
        case 2:
            if (F_080A9458()) CardListScreen.box_step = 3;
            return 1;
        case 3:
            if (FadeOutNameEntry()) {
                CloseNameEntry();
                CopyEnteredName((u8 *)SaveData.decks[CardListScreen.deck].name);
                LoadCardListScreen();
                while (!ShowDeckList(CardListScreen.deck));
                CardListScreen.box_step = 4;
                DrawCardListSprites();
            }
            return 1;
        case 4:
            if (FadeInCardList()) {
                CardListScreen.box_step = 0;
                CardListScreen.box_frame = 0;
                CardListScreen.mode = LIST_MODE_DECKS;
                CardListQueue.menu_open = 0;
                CardListQueue.end = 0;
                CardListQueue.first = 0;
            }
            return 1;
    }
    return 0;
}
