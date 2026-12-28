#include "global.h"
#include "game/card.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
u16 ShouldConfirmActivation(u32 card);
void LoadCardListMenuPictures(void);
void LoadListButton(u32 kind, u32 entry);

static inline struct CardListHalf *ActiveList(void) {
    return &CardListData.lists[CardListData.active_list];
}

void InitListMenu(void) {
    u32 card = GetCardListCard(CardListData.active_list, CardListData.lists[CardListData.active_list].chosen);

    CardListScreen.has_menu_halves = 0;
    CardListScreen.related_shown = 0;
    CardListScreen.menu_entries = 0;
    if (CardListScreen.deck_list_shown) {
        CardListScreen.menu_entries = MASK_BIT(LIST_MENU_EDIT_DECK) | MASK_BIT(LIST_MENU_COPY_DECK) |
                                      MASK_BIT(LIST_MENU_NAME_DECK) | MASK_BIT(LIST_MENU_LEAVE);
        CardListScreen.menu_entry = LIST_MENU_EDIT_DECK;
        if (CardListScreen.deck == 7) {
            CardListScreen.menu_entries =
                MASK_BIT(LIST_MENU_EDIT_DECK) | MASK_BIT(LIST_MENU_COPY_DECK) | MASK_BIT(LIST_MENU_LEAVE);
        } else if (CardListData.lists[1].count != 0) {
            SHOW_MENU_ENTRY(LIST_MENU_ERASE_DECK);
        }
    } else {
        CardListScreen.menu_entries = MASK_BIT(LIST_MENU_GROUPS) | MASK_BIT(LIST_MENU_SORT) |
                                      MASK_BIT(LIST_MENU_PICTURES) | MASK_BIT(LIST_MENU_LEAVE);
        switch (CardListData.screen) {
            case LIST_SCREEN_DECK_EDITOR:
                SHOW_MENU_ENTRY(LIST_MENU_DECKS);
                if (CardListData.deck != 7) SHOW_MENU_ENTRY(LIST_MENU_MOVE_CARD);
                if (ShouldConfirmActivation(card)) SHOW_MENU_ENTRY(LIST_MENU_CARD_SETTINGS);
                if (ActiveList()->source == CARD_LIST_TRUNK && !IsFusionMonster(card))
                    CardListScreen.has_menu_halves = 1;
                else if (ActiveList()->source == CARD_LIST_DECK) SHOW_MENU_ENTRY(LIST_MENU_DECK_PARTS);
                break;
            case LIST_SCREEN_TRUNK_LIST:
                SHOW_MENU_ENTRY(LIST_MENU_FINISH);
                break;
            case LIST_SCREEN_SIDE_DECK_EDITOR:
                if (!IsFusionMonster(card)) SHOW_MENU_ENTRY(LIST_MENU_MOVE_CARD);
                if (CardListData.main_count_before != CardListData.main_count)
                    HIDE_MENU_ENTRY(LIST_MENU_LEAVE);
                break;
        }
        if (card == 0) {
            CardListScreen.menu_entries &=
                ~(MASK_BIT(LIST_MENU_MOVE_CARD) | MASK_BIT(LIST_MENU_SORT) | MASK_BIT(LIST_MENU_PICTURES) |
                  MASK_BIT(LIST_MENU_FINISH) | MASK_BIT(LIST_MENU_CARD_SETTINGS));
            CardListScreen.has_menu_halves = 0;
        }
        if (CardListData.must_choose) HIDE_MENU_ENTRY(LIST_MENU_LEAVE);
        ChooseShownMenuEntry();
        if (CardListScreen.lower_menu_half > 1u) CardListScreen.lower_menu_half = 0;
    }
    LoadCardListMenuPictures();
    LoadListButton(1, CardListScreen.menu_entry);
}
