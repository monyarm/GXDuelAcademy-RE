#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 F_080B8454(void);
void F_080B84CC(void);
void LoadListButton(u32, u32 sort);
void F_080AE8F4(void);
void F_080B31B4(void);
void F_080AE6A0(void);
void F_080B3150(void);
void ShowCardAtCursor(void);
void SetCardMotion(u32);
void PlaySfx(u32 sound);

/* shows a list in another sort order, from its top */
s32 SortShownCardList(u16 order) {
    struct CardListHalf *list = &CardListData.unk_0[CardListData.unk_E188_15];
    u16 shown = order;

    if (F_080B8454()) {
        switch (shown) {
            case 4:
            case 5:
            case 6:
                shown += 6;
        }
    }
    list->unk_70C0_12 = order;
    CardListScreen.scroll[CardListData.unk_E188_15].top = 0;
    CardListScreen.scroll[CardListData.unk_E188_15].cursor = 0;
    F_080B84CC();
    LoadListButton(0, shown);
    if (CardListData.unk_E188_15 == 1) {
        if (CardListScreen.scroll[1].unk_0_5) F_080AE8F4();
        else F_080B31B4();
    } else {
        if (CardListScreen.scroll[0].unk_0_5) F_080AE6A0();
        else F_080B3150();
    }
    if (CardListScreen.unk_1818_1 == 0) {
        ShowCardAtCursor();
        SetCardMotion(2);
    }
    PlaySfx(SOUND_CURSOR);
}
