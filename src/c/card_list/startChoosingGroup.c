#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
u16 HasFusionGroups(void);
void SetCardMotion(enum CardMotion);
void DrawChosenCardInfo(u32);
void DrawCardListCursor(void);
void LoadListButton(u32, u32 sort);

void StartChoosingGroup(void) {
    s32 sort = CardListData.lists[CardListData.active_list].group;

    if (!CardListScreen.no_groups) {
        if (HasFusionGroups()) {
            switch (sort) {
                case 4:
                case 5:
                case 6:
                    sort += 6;
            }
        }
        SetCardMotion(CARD_MOTION_LEAVE);
        DrawChosenCardInfo(0);
        CardListScreen.mode = LIST_MODE_GROUPS;
        DrawCardListCursor();
        LoadListButton(0, sort);
    }
}
