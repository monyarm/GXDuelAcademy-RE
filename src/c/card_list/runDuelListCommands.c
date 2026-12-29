#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/DuelState.h"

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
s32 OpenDuelListMenu(void);
void RunDuelListMenuEntry(u32 choice);
void DrawListPrompt(u32 prompt);
void UpdateListPrompt(u32 entry);
void ToggleCardListChoice(struct CardListEntry *entry);
s32 MoveChosenEntry(u32 down);
void ChangeEntryCounters(u32 index, u32 more);

u16 RunDuelListCommands(void) {
    u32 more = 0;
    u32 chosen, top;
    enum CardListCommand command;
    u16 first_arg, second_arg;
    u32 word;
    u16 at;

    if (CardListQueue.first == CardListQueue.end) return 0;
    if (CHOSEN_CARD_MOVES) return 0;
    if (CardListScreen.text_box_shown) return 0;
    if (CardListQueue.dialog_open) return 0;
    command = LIST_COMMAND.command;
    first_arg = LIST_COMMAND.args[0];
    second_arg = LIST_COMMAND.args[1];
    word = HALVES(LIST_COMMAND.args[0], LIST_COMMAND.args[1]);
    switch (command) {
        case LIST_COMMAND_FADE_IN:
            switch (CardListQueue.step) {
                case 0:
                    LoadCardListScreen();
                    CardListParams.marks_changed = 1;
                    CardListQueue.step++;
                    return 0;
                case 1:
                    if (!FadeInCardList()) return 0;
                    break;
            }
            break;
        case LIST_COMMAND_CHOOSE_GROUP:
            StartChoosingGroup();
            DrawListPrompt(1);
            break;
        case LIST_COMMAND_CHOOSE_CARD:
            StartChoosingCard();
            DrawListPrompt(0);
            break;
        case LIST_COMMAND_MOVE_CURSOR: {
            at = CardListScreen.scroll[0].top + CardListScreen.scroll[0].cursor;
            chosen = CardListData.lists[0].chosen;
            top = CardListScreen.scroll[0].top;
            if (ACTIVE_SCROLL.as_pictures) {
                u16 row = at / CARDS_PER_ROW;
                u16 to_row = first_arg / CARDS_PER_ROW;
                u16 column = at % CARDS_PER_ROW;
                u16 to_column = first_arg % CARDS_PER_ROW;

                if (row > to_row) {
                    if (MovePictureCursorUp()) {
                        if (to_row < row - 1) more = 1;
                        else if (column != to_column) more = 1;
                    }
                } else if (row < to_row) {
                    if (MovePictureCursorDown()) {
                        if (to_row > row + 1) more = 1;
                        else if (column != to_column) more = 1;
                    }
                } else if (column > to_column) {
                    if (MoveCardListCursorLeft() && to_column < column - 1) more = 1;
                } else if (column < to_column) {
                    if (MoveCardListCursorRight() && to_column > column + 1) more = 1;
                }
            } else {
                if (CardListScreen.scroll[0].drawing_names) return 0;
                if (first_arg < at) {
                    if (MoveCardListCursorUp() && first_arg < at - 1) more = 1;
                } else if (first_arg > at) {
                    if (MoveCardListCursorDown() && first_arg > at + 1) more = 1;
                }
            }
            if (top != CardListScreen.scroll[0].top) CardListParams.marks_changed = 1;
            UpdateListPrompt(chosen);
            if (more) return 0;
            break;
        }
        case LIST_COMMAND_SHOW_GROUP:
            CardListParams.marks_changed = 1;
            ShowCardListGroup(first_arg);
            break;
        case LIST_COMMAND_SORT:
            CardListParams.marks_changed = 1;
            SortShownList(SORT_ORDER(first_arg), SORT_IS_DESCENDING(first_arg));
            break;
        case LIST_COMMAND_OPEN_MENU:
            if (!OpenDuelListMenu()) return 0;
            break;
        case LIST_COMMAND_CHOOSE_MENU_ENTRY:
            ChooseListMenuEntry(first_arg);
            break;
        case LIST_COMMAND_RUN_MENU_ENTRY:
            RunDuelListMenuEntry(first_arg);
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
        case LIST_COMMAND_CLOSE_SCROLL_BAR: {
            chosen = CardListData.lists[0].chosen;
            CardListParams.marks_changed = 1;
            CloseListScrollBar(first_arg);
            UpdateListPrompt(chosen);
            PlaySfx(SOUND_CONFIRM);
            break;
        }
        case LIST_COMMAND_OPEN_SORT_BOX:
            if (!OpenSortBox()) return 0;
            break;
        case LIST_COMMAND_CHOOSE_SORT_ORDER:
            SortListInChosenOrder(first_arg);
            break;
        case LIST_COMMAND_CLOSE_SORT_BOX:
            if (!CloseSortBox()) return 0;
            break;
        case LIST_COMMAND_TOGGLE_CARD:
            CardListParams.marks_changed = 1;
            ToggleCardListChoice(&CardListData.lists[0].entries[first_arg]);
            break;
        case LIST_COMMAND_MOVE_CARD:
            CardListParams.marks_changed = 1;
            at = CardListScreen.scroll[0].top + CardListScreen.scroll[0].cursor;
            if (first_arg < at) {
                if (MoveChosenEntry(0) && first_arg < at - 1) return 0;
            } else if (first_arg > at) {
                if (MoveChosenEntry(1) && first_arg > at + 1) return 0;
            }
            break;
        case LIST_COMMAND_ADD_COUNTER:
            ChangeEntryCounters(first_arg, 1);
            break;
        case LIST_COMMAND_REMOVE_COUNTER:
            ChangeEntryCounters(first_arg, 0);
            break;
        case LIST_COMMAND_LEAVE:
            switch (CardListParams.purpose) {
                case LIST_SHOWN:
                case LIST_CHOOSE_2:
                case LIST_CHOOSE_ANY:
                    CardListParams.chosen_count = 0;
                    PlaySfx(SOUND_CANCEL);
                    return 1;
            }
            DrawListPrompt(1);
            PlaySfx(SOUND_ERROR);
            break;
        case LIST_COMMAND_ASK_TO_LEAVE:
            return 1;
        case LIST_COMMAND_LOOK_AT_FIELD:
            DuelState.looking_at_field = 1;
            END_LIST_COMMAND();
            return 1;
        case LIST_COMMAND_START_TUTORIAL:
            StartTutorial(2, word);
            break;
        case LIST_COMMAND_SHOW_TUTORIAL_HAND:
            if (!ShowTutorialHand(first_arg, second_arg)) return 0;
            break;
    }
    END_LIST_COMMAND();
    return 0;
}
