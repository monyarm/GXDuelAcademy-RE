#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 HasFusionGroups(void);
void F_080B84CC(void);
void LoadListButton(u32, u32 sort);
void F_080AE8F4(void);
void F_080B31B4(void);
void F_080AE6A0(void);
void F_080B3150(void);
void ShowCardAtCursor(void);
void SetCardMotion(u32);
void PlaySfx(u32 sound);

/* shows another group of a list, from its top */
s32 ShowCardListGroup(u16 group) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    u16 name = group;

    if (HasFusionGroups()) {
        switch (name) {
            case 4:
            case 5:
            case 6:
                name += 6;
        }
    }
    list->group = group;
    CardListScreen.scroll[CardListData.active_list].top = 0;
    CardListScreen.scroll[CardListData.active_list].cursor = 0;
    F_080B84CC();
    LoadListButton(0, name);
    if (CardListData.active_list == 1) {
        if (CardListScreen.scroll[1].as_pictures) F_080AE8F4();
        else F_080B31B4();
    } else {
        if (CardListScreen.scroll[0].as_pictures) F_080AE6A0();
        else F_080B3150();
    }
    if (CardListScreen.mode == LIST_MODE_CARDS) {
        ShowCardAtCursor();
        SetCardMotion(2);
    }
    PlaySfx(SOUND_CURSOR);
}
