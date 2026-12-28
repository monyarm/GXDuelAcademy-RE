#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
void LoadListMenuPictures(void);
void LoadListButton(u32 kind, u32 entry);

void InitDuelListMenu(void) {
    u32 card = GetCardListCard(CardListData.active_list, CardListData.lists[CardListData.active_list].chosen);
    s32 at = CardListScreen.scroll[0].top + (u8)CardListScreen.scroll[0].cursor;
    s32 count = CardListData.lists[0].count;

    CardListScreen.menu_entries = MASK_BIT(LIST_MENU_CHOOSE) | MASK_BIT(LIST_MENU_GROUPS) |
                                  MASK_BIT(LIST_MENU_SORT) | MASK_BIT(LIST_MENU_PICTURES) |
                                  MASK_BIT(LIST_MENU_FINISH) | MASK_BIT(LIST_MENU_LOOK_AT_FIELD);
    switch (CardListParams.purpose) {
        case LIST_SHOWN:
            HIDE_MENU_ENTRY(LIST_MENU_CHOOSE);
            HIDE_MENU_ENTRY(LIST_MENU_FINISH);
            HIDE_MENU_ENTRY(LIST_MENU_LOOK_AT_FIELD);
            SHOW_MENU_ENTRY(LIST_MENU_LEAVE);
            break;
        case LIST_PUT_IN_ORDER:
            CardListScreen.menu_entries &= ~(MASK_BIT(LIST_MENU_CHOOSE) | MASK_BIT(LIST_MENU_GROUPS) |
                                             MASK_BIT(LIST_MENU_SORT) | MASK_BIT(LIST_MENU_PICTURES));
            SHOW_MENU_ENTRY(LIST_MENU_RESTORE_ORDER);
            if (at != 0) SHOW_MENU_ENTRY(LIST_MENU_MOVE_UP);
            if (at < count - 1) SHOW_MENU_ENTRY(LIST_MENU_MOVE_DOWN);
            break;
        case LIST_ADD_COUNTERS:
        case LIST_REMOVE_COUNTERS:
            HIDE_MENU_ENTRY(LIST_MENU_CHOOSE);
            if (CardListParams.required_count > (u32)CardListParams.chosen_count)
                HIDE_MENU_ENTRY(LIST_MENU_FINISH);
            break;
        case LIST_CHOOSE:
        case LIST_CHOOSE_TRIBUTES:
        case LIST_CHOOSE_MATERIALS:
            if (CardListParams.required_count > (u32)CardListParams.chosen_count)
                HIDE_MENU_ENTRY(LIST_MENU_FINISH);
            break;
        case LIST_CHOOSE_SOME:
            if (CardListParams.chosen_count == 0) HIDE_MENU_ENTRY(LIST_MENU_FINISH);
            break;
    }
    if (CardListParams.purpose != LIST_CHOOSE_TRIBUTES && CardListParams.required_count == 1) {
        HIDE_MENU_ENTRY(LIST_MENU_CHOOSE);
        if (card != 0) SHOW_MENU_ENTRY(LIST_MENU_FINISH);
    }
    if (card == 0)
        CardListScreen.menu_entries &=
            ~(MASK_BIT(LIST_MENU_CHOOSE) | MASK_BIT(LIST_MENU_SORT) | MASK_BIT(LIST_MENU_PICTURES));
    ChooseShownMenuEntry();
    LoadListMenuPictures();
    LoadListButton(1, CardListScreen.menu_entry);
}
