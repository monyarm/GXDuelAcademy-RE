#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void ShowCardListMessage(enum CardListMessage message);
u32 GetCardListCard(u16 list, s32 index);
void PushCardListCommand(enum CardListCommand, u32, u32, u32);

s32 DeckListReleaseR(void) {
    u32 box = CardListScreen.mode;

    if (box == 0) {
        if (CardListScreen.r_pressed) {
            FORGET_HELD_BUTTONS();
            switch (CardListData.screen) {
                case LIST_SCREEN_DECK_EDITOR:
                    if (CardListData.deck == 7) {
                        ShowCardListMessage(LIST_MESSAGE_DECK_NOT_EDITABLE);
                        return 1;
                    }
                case LIST_SCREEN_SIDE_DECK_EDITOR:
                    PushCardListCommand(LIST_COMMAND_REMOVE_FROM_DECK,
                                        GetCardListCard(CardListData.active_list,
                                                        CardListData.lists[CardListData.active_list].chosen),
                                        0, 0);
                    break;
            }
        }
        return 1;
    }
    return 0;
}
