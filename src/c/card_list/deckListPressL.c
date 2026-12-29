#include "global.h"
#include "game/card_list.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void PushCardListCommand(enum CardListCommand, u32, u32, u32);
void ShowCardListMessage(enum CardListMessage message);
u32 GetCardListCard(u16 list, s32 index);

s32 DeckListPressL(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_CARDS:
            switch (CardListData.screen) {
                case LIST_SCREEN_DECK_EDITOR:
                    if (CardListData.deck == 7) {
                        ShowCardListMessage(LIST_MESSAGE_DECK_NOT_EDITABLE);
                        return 1;
                    }
                case LIST_SCREEN_SIDE_DECK_EDITOR:
                    PushCardListCommand(LIST_COMMAND_ADD_TO_DECK,
                                        GetCardListCard(CardListData.active_list,
                                                        CardListData.lists[CardListData.active_list].chosen),
                                        0, 0);
                    return 1;
            }
            break;
        case LIST_MODE_SORT_BOX:
            PushCardListCommand(LIST_COMMAND_CLOSE_SORT_BOX, 0, 0, 0);
            PushCardListCommand(LIST_COMMAND_SORT, CardListScreen.box_choice | SORT_DESCENDING, 0, 0);
            return 1;
    }
    return 0;
}
