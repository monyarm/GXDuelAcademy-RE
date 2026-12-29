#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

void LoadCardListScreen(void);
s32 FadeInCardList(void);
void StartChoosingGroup(void);
void StartChoosingCard(void);
void ShowCardListGroup(u32 group);
void SortShownList(u32 order, u32 descending);
s32 MovePictureCursorUp(void);
s32 MovePictureCursorDown(void);
s32 MoveCardListCursorUp(void);
s32 MoveCardListCursorDown(void);
s32 MoveCardListCursorLeft(void);
s32 MoveCardListCursorRight(void);
void SetCardMotion(enum CardMotion motion);
s32 OpenCardDescriptionPopup(void);
s32 ScrollCardTextUp(void);
s32 ScrollCardTextDown(void);
s32 CloseCardDescriptionPopup(void);
void OpenListScrollBar(void);
void MoveListScrollBar(u32 entry);
void CloseListScrollBar(u32 entry);
void ChooseListMenuEntry(u32 choice);
s32 CloseListMenu(void);
s32 OpenSortBox(void);
void SortListInChosenOrder(u32 order);
s32 CloseSortBox(void);
void StartTutorial(u32 duelist, u32 value);
s32 ShowTutorialHand(u32 index, u32 frames);
void PlaySfx(enum Sound id);
s32 OpenListMenu(void);
void RunListMenuEntry(u32 entry);
void ShowDeckPart(u32 part);
void ShowRelatedCardsEntry(u32 shown);
s32 MoveCardToOtherList(u32 side, u32 to, u32 card);
void SwitchCardList(u32 list);
void ChangeListView(enum CardListView view);
s32 ShowDeckList(u32 deck);
s32 OpenDeckPartBox(void);
void ChooseDeckPart(u32 choice);
s32 CloseDeckPartBox(void);
s32 ChangeEditedDeck(u32 deck);
void EditDeck(u32 deck);
s32 HasMoreCopiesThanAllowed(void);
void ShowCardListMessage(enum CardListMessage message);

u16 RunDeckListCommands(void) {
    enum CardListCommand command;
    u16 first_arg, second_arg, third_arg;
    u32 word;
    u16 at;

    if (CardListQueue.first == CardListQueue.end) return 0;
    if (CHOSEN_CARD_MOVES) return 0;
    if (CardListScreen.text_box_shown) return 0;
    if (CardListQueue.dialog_open) return 0;
    command = LIST_COMMAND.command;
    first_arg = LIST_COMMAND.args[0];
    second_arg = LIST_COMMAND.args[1];
    third_arg = LIST_COMMAND.args[2];
    word = HALVES(LIST_COMMAND.args[0], LIST_COMMAND.args[1]);
    switch (command) {
        case LIST_COMMAND_FADE_IN:
            switch (CardListQueue.step) {
                case 0:
                    LoadCardListScreen();
                    CardListQueue.step++;
                    return 0;
                case 1:
                    if (!FadeInCardList()) return 0;
                    break;
            }
            break;
        case LIST_COMMAND_CHOOSE_GROUP:
            StartChoosingGroup();
            break;
        case LIST_COMMAND_CHOOSE_CARD:
            StartChoosingCard();
            break;
        case LIST_COMMAND_MOVE_CURSOR:
            at = ACTIVE_ENTRY;
            if (ACTIVE_SCROLL.as_pictures) {
                u16 row = at / CARDS_PER_ROW;
                u16 to_row = first_arg / CARDS_PER_ROW;
                u16 column = at % CARDS_PER_ROW;
                u16 to_column = first_arg % CARDS_PER_ROW;

                if (row > to_row) {
                    if (MovePictureCursorUp()) {
                        if (to_row < row - 1) return 0;
                        if (column != to_column) return 0;
                    }
                } else if (row < to_row) {
                    if (MovePictureCursorDown()) {
                        if (to_row > row + 1) return 0;
                        if (column != to_column) return 0;
                    }
                } else if (column > to_column) {
                    if (MoveCardListCursorLeft() && to_column < column - 1) return 0;
                } else if (column < to_column) {
                    if (MoveCardListCursorRight() && to_column > column + 1) return 0;
                }
            } else {
                if (ACTIVE_SCROLL.drawing_names) return 0;
                if (first_arg < at) {
                    if (MoveCardListCursorUp() && first_arg < at - 1) return 0;
                } else if (first_arg > at) {
                    if (MoveCardListCursorDown() && first_arg > at + 1) return 0;
                }
            }
            break;
        case LIST_COMMAND_SHOW_GROUP:
            ShowCardListGroup(first_arg);
            break;
        case LIST_COMMAND_SORT:
            SortShownList(SORT_ORDER(first_arg), SORT_IS_DESCENDING(first_arg));
            break;
        case LIST_COMMAND_SHOW_DECK_PART:
            ShowDeckPart(first_arg);
            break;
        case LIST_COMMAND_OPEN_MENU:
            if (!OpenListMenu()) return 0;
            break;
        case LIST_COMMAND_CHOOSE_MENU_ENTRY:
            ChooseListMenuEntry(first_arg);
            break;
        case LIST_COMMAND_RUN_MENU_ENTRY:
            RunListMenuEntry(first_arg);
            break;
        case LIST_COMMAND_CLOSE_MENU:
            if (!CloseListMenu()) return 0;
            break;
        case LIST_COMMAND_SHOW_DETAILS:
            CardListScreen.mode = LIST_MODE_CARD_DETAILS;
            SetCardMotion(CARD_MOTION_LEAVE);
            SET_LIST_DIALOG_OPEN(1);
            PlaySfx(SOUND_CONFIRM);
            break;
        case LIST_COMMAND_OPEN_DESCRIPTION:
            if (!OpenCardDescriptionPopup()) return 0;
            break;
        case LIST_COMMAND_SCROLL_DESCRIPTION:
            at = CardListScreen.text_line;
            if (first_arg < at) {
                if (ScrollCardTextUp() && first_arg < at - 1) return 0;
            } else if (first_arg > at) {
                if (ScrollCardTextDown() && first_arg > at + 1) return 0;
            }
            break;
        case LIST_COMMAND_CLOSE_DESCRIPTION:
            if (!CloseCardDescriptionPopup()) return 0;
            break;
        case LIST_COMMAND_OPEN_SCROLL_BAR:
            OpenListScrollBar();
            break;
        case LIST_COMMAND_MOVE_SCROLL_BAR:
            MoveListScrollBar(first_arg);
            break;
        case LIST_COMMAND_CLOSE_SCROLL_BAR:
            CloseListScrollBar(first_arg);
            CardListQueue.box_moving = 0;
            PlaySfx(SOUND_CONFIRM);
            break;
        case LIST_COMMAND_SHOW_RELATED_ENTRY:
            ShowRelatedCardsEntry(1);
            break;
        case LIST_COMMAND_HIDE_RELATED_ENTRY:
            ShowRelatedCardsEntry(0);
            break;
        case LIST_COMMAND_ADD_TO_DECK:
            if (!MoveCardToOtherList(CardListScreen.deck_part == DECK_PART_SIDE, 0, first_arg))
                PlaySfx(SOUND_ERROR);
            else PlaySfx(SOUND_CARD_SLIDE);
            break;
        case LIST_COMMAND_REMOVE_FROM_DECK:
            if (!MoveCardToOtherList(CardListScreen.deck_part == DECK_PART_SIDE, 1, first_arg))
                PlaySfx(SOUND_ERROR);
            else PlaySfx(SOUND_CARD_SLIDE);
            break;
        case LIST_COMMAND_SWITCH_LIST:
            SwitchCardList(first_arg);
            CardListQueue.end = (CardListQueue.first + 1) % 32;
            break;
        case LIST_COMMAND_VIEW_FIRST:
            ChangeListView(LIST_VIEW_FIRST);
            break;
        case LIST_COMMAND_VIEW_BOTH:
            ChangeListView(LIST_VIEW_BOTH);
            break;
        case LIST_COMMAND_VIEW_SECOND:
            ChangeListView(LIST_VIEW_SECOND);
            break;
        case LIST_COMMAND_SHOW_DECKS:
            CardListScreen.mode = LIST_MODE_DECKS;
            if (!ShowDeckList(first_arg)) return 0;
            break;
        case LIST_COMMAND_OPEN_SORT_BOX:
            if (!OpenSortBox()) return 0;
            break;
        case LIST_COMMAND_CHOOSE_SORT_ORDER:
            SortListInChosenOrder(first_arg);
            break;
        case LIST_COMMAND_CLOSE_SORT_BOX:
            if (!CloseSortBox()) return 0;
            break;
        case LIST_COMMAND_OPEN_DECK_PARTS:
            if (!OpenDeckPartBox()) return 0;
            break;
        case LIST_COMMAND_CHOOSE_DECK_PART:
            ChooseDeckPart(first_arg);
            break;
        case LIST_COMMAND_CLOSE_DECK_PARTS:
            if (!CloseDeckPartBox()) return 0;
            break;
        case LIST_COMMAND_CHANGE_DECK:
            if (!ChangeEditedDeck(first_arg)) return 0;
            break;
        case LIST_COMMAND_EDIT_DECK:
            EditDeck(first_arg);
            break;
        case LIST_COMMAND_LEAVE:
            if (CardListData.tutorial) return 1;
            switch (CardListData.screen) {
                case LIST_SCREEN_DECK_EDITOR:
                    if (CardListData.main_count < DECK_MIN_CARDS) {
                        ShowCardListMessage(LIST_MESSAGE_TOO_FEW_CARDS_IN_DECK);
                        PlaySfx(SOUND_ERROR);
                        break;
                    }
                    if (CardListData.limits_checked && HasMoreCopiesThanAllowed()) {
                        ShowCardListMessage(LIST_MESSAGE_TOO_MANY_LIMITED_CARDS);
                        PlaySfx(SOUND_ERROR);
                        break;
                    }
                    PlaySfx(SOUND_CANCEL);
                    return 1;
                case LIST_SCREEN_SIDE_DECK_EDITOR:
                    if (CardListData.main_count_before != CardListData.main_count) {
                        ShowCardListMessage(LIST_MESSAGE_CANNOT_CHANGE_CARD_COUNT);
                        PlaySfx(SOUND_ERROR);
                        break;
                    }
                    PlaySfx(SOUND_CANCEL);
                    return 1;
                default:
                    if (CardListData.must_choose) {
                        ShowCardListMessage(LIST_MESSAGE_SELECT_CARD);
                        PlaySfx(SOUND_ERROR);
                        break;
                    }
                    PlaySfx(SOUND_CANCEL);
                    return 1;
            }
            break;
        case LIST_COMMAND_ASK_TO_LEAVE:
            return 1;
        case LIST_COMMAND_START_TUTORIAL:
            StartTutorial(third_arg, word);
            break;
        case LIST_COMMAND_SHOW_TUTORIAL_HAND:
            if (!ShowTutorialHand(first_arg, second_arg)) return 0;
            break;
    }
    END_LIST_COMMAND();
    return 0;
}
