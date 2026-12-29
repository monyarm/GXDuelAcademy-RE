#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

u32 GetCardListCard(u32 list, u32 entry);
u32 OpenRelatedCards(u32 side, u32 to, u32 card);
u16 MoveCardToOtherList(u32 side, u32 to, u32 card);
void PushCardListCommand(enum CardListCommand command, u32 a, u32 b, u32 c);
void ToggleListPictures(void);
void SetCardMotion(enum CardMotion motion);
void PlaySfx(enum Sound sound);

#define OTHER_LIST OTHER_LIST_OF(CardListData.active_list)
#define CHOSEN_CARD \
    GetCardListCard(CardListData.active_list, CardListData.lists[CardListData.active_list].chosen)
/* those that wait behind the running one */
#define FORGET_NEXT_COMMANDS()                          \
    CardListQueue.end = (CardListQueue.first + 1) % 32; \
    CardListQueue.box_moving = 1

void RunListMenuEntry(u16 entry) {
    enum Sound sound = SOUND_CONFIRM;

    switch (entry) {
        case LIST_MENU_MOVE_CARD:
            if (CardListScreen.related_shown) {
                if (!OpenRelatedCards(CardListScreen.lower_menu_half, OTHER_LIST, CHOSEN_CARD)) {
                    sound = SOUND_ERROR;
                    break;
                }
            }
            if (CardListScreen.mode == LIST_MODE_RELATED_CARDS) return;
            if (!MoveCardToOtherList(CardListScreen.lower_menu_half, OTHER_LIST, (u16)CHOSEN_CARD)) {
                CardListScreen.adding_related = 0;
                sound = SOUND_ERROR;
            } else {
                sound = SOUND_CARD_SLIDE;
            }
            break;
        case LIST_MENU_SORT:
            PushCardListCommand(LIST_COMMAND_OPEN_SORT_BOX, 0, 0, 0);
            break;
        case LIST_MENU_PICTURES:
            ToggleListPictures();
            break;
        case LIST_MENU_FINISH:
            MoveCardToOtherList(0, 1, (u16)CHOSEN_CARD);
            CardListScreen.card_motion = CARD_MOTION_HIDDEN;
            PushCardListCommand(LIST_COMMAND_ASK_TO_LEAVE, 0, 0, 0);
            break;
        case LIST_MENU_GROUPS:
            PushCardListCommand(LIST_COMMAND_CHOOSE_GROUP, 0, 0, 0);
            break;
        case LIST_MENU_DECK_PARTS:
            PushCardListCommand(LIST_COMMAND_OPEN_DECK_PARTS, 0, 0, 0);
            break;
        case LIST_MENU_EDIT_DECK:
            FORGET_NEXT_COMMANDS();
            PushCardListCommand(LIST_COMMAND_EDIT_DECK, CardListScreen.deck, 0, 0);
            break;
        case LIST_MENU_DECKS:
            SetCardMotion(CARD_MOTION_LEAVE);
            FORGET_NEXT_COMMANDS();
            PushCardListCommand(LIST_COMMAND_SHOW_DECKS, CardListData.deck, 0, 0);
            break;
        case LIST_MENU_COPY_DECK:
            CardListScreen.mode = LIST_MODE_COPY_DECK;
            SET_LIST_DIALOG_OPEN(1);
            break;
        case LIST_MENU_ERASE_DECK:
            CardListScreen.mode = LIST_MODE_ERASE_DECK;
            SET_LIST_DIALOG_OPEN(1);
            break;
        case LIST_MENU_NAME_DECK:
            CardListScreen.mode = LIST_MODE_NAME_DECK;
            SET_LIST_DIALOG_OPEN(1);
            break;
        case LIST_MENU_CARD_SETTINGS:
            CardListScreen.mode = LIST_MODE_CARD_SETTINGS;
            SetCardMotion(CARD_MOTION_LEAVE);
            SET_LIST_DIALOG_OPEN(1);
            break;
        case LIST_MENU_LEAVE:
            if (CardListScreen.deck_list_shown) {
                CardListData.deck = CardListScreen.deck;
                SAVE_DECK = CardListScreen.deck;
            }
            PushCardListCommand(LIST_COMMAND_LEAVE, 0, 0, 0);
            return;
    }
    PlaySfx(sound);
}
