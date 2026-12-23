#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

u32 F_080B8454(void);
void SortShownCardList(u16 order);
void F_080D2B94(void);
void PlaySfx(u32 sound);

/* chooses the sort order of the opened cards: L and R the one before and after, A or Start opens the box; 1 on B */
s32 ChooseOpenedCardsOrder(void) {
    u16 order;

    if (SysState.keys_pressed & KEY_LEFT) {
        order = CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12;
        if (order != 0) order--;
        else order = F_080B8454() ? 6 : 9;
        SortShownCardList(order);
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        order = CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12;
        if ((s32)order < (F_080B8454() ? 6 : 9)) order++;
        else order = 0;
        SortShownCardList(order);
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & (KEY_A | KEY_DOWN)) {
        F_080D2B94();
        PlaySfx(SOUND_CONFIRM);
    }
    if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}
