#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

u32 HasFusionGroups(void);
void ShowCardListGroup(u16 group);
void ShowOpenedCard(void);
void PlaySfx(enum Sound sound);

/* the group of the opened cards to show: left and right the one before and after, A or down opens the box; 1 on B */
s32 ChooseOpenedCardsGroup(void) {
    u16 group;

    if (SysState.keys_pressed & KEY_LEFT) {
        group = CardListData.lists[CardListData.active_list].group;
        if (group != 0) group--;
        else group = HasFusionGroups() ? FUSION_CARD_GROUPS - 1 : CARD_GROUPS - 1;
        ShowCardListGroup(group);
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        group = CardListData.lists[CardListData.active_list].group;
        if ((s32)group < (HasFusionGroups() ? FUSION_CARD_GROUPS - 1 : CARD_GROUPS - 1)) group++;
        else group = 0;
        ShowCardListGroup(group);
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & (KEY_A | KEY_DOWN)) {
        ShowOpenedCard();
        PlaySfx(SOUND_CONFIRM);
    }
    if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}
