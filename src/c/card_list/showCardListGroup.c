#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 HasFusionGroups(void);
void DrawSortIcon(void);
void LoadListButton(u32, u32 sort);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void ShowCardAtCursor(void);
void SetCardMotion(enum CardMotion);
void PlaySfx(enum Sound sound);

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
    DrawSortIcon();
    LoadListButton(0, name);
    if (CardListData.active_list == 1) {
        if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
        else ShowSecondListNames();
    } else {
        if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
        else ShowFirstListNames();
    }
    if (CardListScreen.mode == LIST_MODE_CARDS) {
        ShowCardAtCursor();
        SetCardMotion(CARD_MOTION_COVER);
    }
    PlaySfx(SOUND_CURSOR);
}
