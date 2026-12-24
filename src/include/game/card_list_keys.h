#ifndef GAME_CARD_LIST_KEYS_H
#define GAME_CARD_LIST_KEYS_H

/* What the keys do in the duel's card list and in the deck editor's lists. The handlers of the two are copies with
   small differences: `is_deck` is 1 for the deck editor's. */

#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void PushCardListCommand(u32 command, u32 a1, u32 a2, u32 a3);
void PlaySfx(u32 sound);
s32 HasFusionGroups(void);
s32 IsLowerMenuHalfChosen(void);
s32 IsUpperMenuHalfChosen(void);
u32 GetPreviousShownMenuEntry(void);
u32 GetNextShownMenuEntry(void);
u16 GetPreviousSortOrder(void);
u16 GetNextSortOrder(void);
u16 GetPreviousDeckPart(void);
u16 GetNextDeckPart(void);

/* clang-format does not understand a case inside IF()() */
/* clang-format off */
#define ACTIVE_LIST        CardListData.lists[CardListData.active_list]
#define ACTIVE_SCROLL      CardListScreen.scroll[CardListData.active_list]
#define ACTIVE_ENTRY       (ACTIVE_SCROLL.top + ACTIVE_SCROLL.cursor)
#define ACTIVE_GROUP_COUNT ACTIVE_LIST.group_counts[ACTIVE_LIST.group]
/* the commands sent before are not all done */
#define LIST_IS_BUSY       (CardListQueue.first != CardListQueue.end)
/* the number of steps from one end of the scroll bar to the other */
#define SCROLL_BAR_STEPS   36u

#define GO_BACK_TO_GROUPS()                                  \
    PushCardListCommand(LIST_COMMAND_CHOOSE_GROUP, 0, 0, 0); \
    if (CardListScreen.no_groups) PlaySfx(SOUND_ERROR);      \
    else PlaySfx(SOUND_CANCEL)

/* B and R do one thing when released and another when held, so what is held is noted here */
#define DEFINE_LIST_HOLD_KEYS(name, is_deck)                                                                               \
    void name(void) {                                                                                                      \
        switch (CardListScreen.mode) {                                                                                     \
            case LIST_MODE_CARDS:                                                                                          \
                if (SysState.keys_pressed & KEY_B) {                                                                       \
                    FORGET_HELD_BUTTONS();                                                                                 \
                    CardListScreen.b_pressed = 1;                                                                          \
                }                                                                                                          \
                if (SysState.keys_pressed & KEY_R) {                                                                       \
                    FORGET_HELD_BUTTONS();                                                                                 \
                    CardListScreen.r_pressed = 1;                                                                          \
                }                                                                                                          \
                break;                                                                                                     \
            IF(is_deck)(                                                                                                   \
            case LIST_MODE_MENU:                                                                                           \
                if (CardListData.screen == LIST_SCREEN_DECK_EDITOR) {                                                      \
                    if (SysState.keys_released & KEY_L) PushCardListCommand(LIST_COMMAND_HIDE_RELATED_ENTRY, 0, 0, 0);     \
                    else if (SysState.keys_pressed & KEY_L) PushCardListCommand(LIST_COMMAND_SHOW_RELATED_ENTRY, 0, 0, 0); \
                }                                                                                                          \
                break;                                                                                                     \
            )                                                                                                              \
            case LIST_MODE_SCROLL_BAR:                                                                                     \
                if (!(SysState.keys_held & KEY_B)) {                                                                       \
                    PushCardListCommand(LIST_COMMAND_CLOSE_SCROLL_BAR, CardListScreen.scroll_bar_entry, 0, 0);             \
                    IF(is_deck)(CardListQueue.box_moving = 1;)                                                             \
                }                                                                                                          \
                break;                                                                                                     \
            case LIST_MODE_DESCRIPTION:                                                                                    \
                if (!(SysState.keys_held & KEY_R)) {                                                                       \
                    PushCardListCommand(LIST_COMMAND_CLOSE_DESCRIPTION, 0, 0, 0);                                          \
                    IF(is_deck)(CardListQueue.box_moving = 1;)                                                             \
                }                                                                                                          \
                break;                                                                                                     \
        }                                                                                                                  \
    }

/* a button held for 17 frames */
#define DEFINE_LIST_HOLD_BUTTON(name, pressed, held_frames, command, otherwise) \
    s32 name(void) {                                                            \
        struct CardListScreen *screen = &CardListScreen;                        \
        u32 mode = screen->mode;                                                \
                                                                                \
        if (mode == LIST_MODE_CARDS) {                                          \
            if (screen->pressed && screen->held_frames++ > 16u) {               \
                FORGET_HELD_BUTTONS();                                          \
                PushCardListCommand(command, 0, 0, 0);                          \
                return 1;                                                       \
            }                                                                   \
            return otherwise;                                                   \
        }                                                                       \
        return 0;                                                               \
    }

#define DEFINE_LIST_PRESS_A(name, is_deck)                                                         \
    s32 name(void) {                                                                               \
        switch (CardListScreen.mode) {                                                             \
            case LIST_MODE_GROUPS:                                                                 \
                PushCardListCommand(LIST_COMMAND_CHOOSE_CARD, 0, 0, 0);                            \
                PlaySfx(SOUND_CONFIRM);                                                            \
                return 1;                                                                          \
            case LIST_MODE_CARDS:                                                                  \
            case LIST_MODE_EMPTY:                                                                  \
            IF(is_deck)(case LIST_MODE_DECKS:)                                                     \
                FORGET_HELD_BUTTONS();                                                             \
                PushCardListCommand(LIST_COMMAND_OPEN_MENU, 0, 0, 0);                              \
                PlaySfx(SOUND_CONFIRM);                                                            \
                return 1;                                                                          \
            case LIST_MODE_MENU:                                                                   \
                PushCardListCommand(LIST_COMMAND_CLOSE_MENU, 0, 0, 0);                             \
                PushCardListCommand(LIST_COMMAND_RUN_MENU_ENTRY, CardListScreen.menu_entry, 0, 0); \
                return 1;                                                                          \
            case LIST_MODE_SORT_BOX:                                                               \
                PushCardListCommand(LIST_COMMAND_CLOSE_SORT_BOX, 0, 0, 0);                         \
                PushCardListCommand(LIST_COMMAND_SORT, CardListScreen.box_choice, 0, 0);           \
                PlaySfx(SOUND_CONFIRM);                                                            \
                return 1;                                                                          \
            IF(is_deck)(                                                                           \
            case LIST_MODE_DECK_PARTS:                                                             \
                PushCardListCommand(LIST_COMMAND_CLOSE_DECK_PARTS, 0, 0, 0);                       \
                PushCardListCommand(LIST_COMMAND_SHOW_DECK_PART, CardListScreen.box_choice, 0, 0); \
                PlaySfx(SOUND_CONFIRM);                                                            \
                return 1;                                                                          \
            )                                                                                      \
        }                                                                                          \
        return 0;                                                                                  \
    }

#define DEFINE_LIST_PRESS_B(name, is_deck)                                            \
    s32 name(void) {                                                                  \
        switch (CardListScreen.mode) {                                                \
            case LIST_MODE_GROUPS:                                                    \
                PushCardListCommand(LIST_COMMAND_LEAVE, 0, 0, 0);                     \
                return 1;                                                             \
            case LIST_MODE_EMPTY:                                                     \
                GO_BACK_TO_GROUPS();                                                  \
                return 1;                                                             \
            case LIST_MODE_MENU:                                                      \
                PushCardListCommand(LIST_COMMAND_CLOSE_MENU, 0, 0, 0);                \
                PlaySfx(SOUND_CANCEL);                                                \
                return 1;                                                             \
            case LIST_MODE_SORT_BOX:                                                  \
                PushCardListCommand(LIST_COMMAND_CLOSE_SORT_BOX, 0, 0, 0);            \
                PushCardListCommand(LIST_COMMAND_OPEN_MENU, 0, 0, 0);                 \
                PlaySfx(SOUND_CANCEL);                                                \
                return 1;                                                             \
            IF(is_deck)(                                                              \
            case LIST_MODE_DECK_PARTS:                                                \
                PushCardListCommand(LIST_COMMAND_CLOSE_DECK_PARTS, 0, 0, 0);          \
                PushCardListCommand(LIST_COMMAND_OPEN_MENU, 0, 0, 0);                 \
                PlaySfx(SOUND_CANCEL);                                                \
                return 1;                                                             \
            case LIST_MODE_DECKS:                                                     \
                PushCardListCommand(LIST_COMMAND_EDIT_DECK, CardListData.deck, 0, 0); \
                PlaySfx(SOUND_CANCEL);                                                \
                return 1;                                                             \
            )                                                                         \
        }                                                                             \
        return 0;                                                                     \
    }

#define DEFINE_LIST_PRESS_START(name)                                 \
    s32 name(void) {                                                  \
        switch (CardListScreen.mode) {                                \
            case LIST_MODE_CARDS:                                     \
                PushCardListCommand(LIST_COMMAND_SHOW_CARD, 0, 0, 0); \
                return 1;                                             \
        }                                                             \
        return 0;                                                     \
    }

#define DEFINE_LIST_PRESS_UP(name, is_deck)                                                               \
    void name(void) {                                                                                     \
        u16 entry, last, step;                                                                            \
                                                                                                          \
        switch (CardListScreen.mode) {                                                                    \
            case LIST_MODE_CARDS:                                                                         \
                IF(is_deck)(if (LIST_IS_BUSY) return;)                                                    \
                entry = ACTIVE_ENTRY;                                                                     \
                if (ACTIVE_SCROLL.as_pictures) {                                                          \
                    last = CARDS_IN_ROW(7, 9, 14, -1);                                                    \
                    step = CARDS_IN_ROW(7, 9, 14, );                                                      \
                } else {                                                                                  \
                    last = 0;                                                                             \
                    step = 1;                                                                             \
                }                                                                                         \
                if (entry <= last) {                                                                      \
                    GO_BACK_TO_GROUPS();                                                                  \
                } else {                                                                                  \
                    PushCardListCommand(LIST_COMMAND_MOVE_CURSOR, entry - step, 0, 0);                    \
                }                                                                                         \
                break;                                                                                    \
            case LIST_MODE_EMPTY:                                                                         \
                GO_BACK_TO_GROUPS();                                                                      \
                break;                                                                                    \
            IF(is_deck)(                                                                                  \
            case LIST_MODE_MENU:                                                                          \
                if (IsLowerMenuHalfChosen())                                                              \
                    PushCardListCommand(LIST_COMMAND_CHOOSE_MENU_ENTRY, CardListScreen.menu_entry, 0, 0); \
                break;                                                                                    \
            )                                                                                             \
            case LIST_MODE_SCROLL_BAR:                                                                    \
                entry = CardListScreen.scroll_bar_entry;                                                  \
                step = ACTIVE_GROUP_COUNT / SCROLL_BAR_STEPS;                                             \
                if (step == 0) step = 1;                                                                  \
                if (entry >= step) PushCardListCommand(LIST_COMMAND_MOVE_SCROLL_BAR, entry - step, 0, 0); \
                else if (entry != 0) PushCardListCommand(LIST_COMMAND_MOVE_SCROLL_BAR, 0, 0, 0);          \
                break;                                                                                    \
            IF(is_deck)(                                                                                  \
            case LIST_MODE_DECKS:                                                                         \
                entry = CardListScreen.deck;                                                              \
                if (entry != 0) PushCardListCommand(LIST_COMMAND_CHANGE_DECK, entry - 1, 0, 0);           \
                break;                                                                                    \
            )                                                                                             \
            case LIST_MODE_DESCRIPTION:                                                                   \
                entry = CardListScreen.text_line;                                                         \
                if (entry != 0) PushCardListCommand(LIST_COMMAND_SCROLL_DESCRIPTION, entry - 1, 0, 0);    \
                break;                                                                                    \
        }                                                                                                 \
    }

/* `move` moves the cursor by `step` from `entry` if that is inside the list */
#define DEFINE_LIST_PRESS_DOWN(name, is_deck, can_move)                                                       \
    void name(void) {                                                                                         \
        u16 entry, last, step;                                                                                \
                                                                                                              \
        switch (CardListScreen.mode) {                                                                        \
            case LIST_MODE_GROUPS:                                                                            \
                PushCardListCommand(LIST_COMMAND_CHOOSE_CARD, 0, 0, 0);                                       \
                PlaySfx(SOUND_CONFIRM);                                                                       \
                break;                                                                                        \
            case LIST_MODE_CARDS:                                                                             \
                IF(is_deck)(if (LIST_IS_BUSY) return;)                                                        \
                entry = ACTIVE_ENTRY;                                                                         \
                last = ACTIVE_GROUP_COUNT - 1;                                                                \
                if (ACTIVE_SCROLL.as_pictures) {                                                              \
                    step = CARDS_IN_ROW(7, 9, 14, );                                                          \
                    if ((u16)(entry / step) == (u16)(last / step)) break;                                     \
                } else {                                                                                      \
                    step = 1;                                                                                 \
                }                                                                                             \
                if (can_move) PushCardListCommand(LIST_COMMAND_MOVE_CURSOR, entry + step, 0, 0);              \
                break;                                                                                        \
            IF(is_deck)(                                                                                      \
            case LIST_MODE_MENU:                                                                              \
                if (IsUpperMenuHalfChosen())                                                                  \
                    PushCardListCommand(LIST_COMMAND_CHOOSE_MENU_ENTRY,                                       \
                                        (u16)(CardListScreen.menu_entry | LOWER_MENU_HALF), 0, 0);            \
                break;                                                                                        \
            )                                                                                                 \
            case LIST_MODE_SCROLL_BAR:                                                                        \
                entry = CardListScreen.scroll_bar_entry;                                                      \
                last = ACTIVE_GROUP_COUNT;                                                                    \
                step = last / SCROLL_BAR_STEPS;                                                               \
                if (step == 0) step = 1;                                                                      \
                if (entry < last - step)                                                                      \
                    PushCardListCommand(LIST_COMMAND_MOVE_SCROLL_BAR, entry + step, 0, 0);                    \
                else if (entry < last - 1) PushCardListCommand(LIST_COMMAND_MOVE_SCROLL_BAR, last - 1, 0, 0); \
                break;                                                                                        \
            IF(is_deck)(                                                                                      \
            case LIST_MODE_DECKS:                                                                             \
                entry = CardListScreen.deck;                                                                  \
                if (entry < 7) PushCardListCommand(LIST_COMMAND_CHANGE_DECK, entry + 1, 0, 0);                \
                break;                                                                                        \
            )                                                                                                 \
            case LIST_MODE_DESCRIPTION:                                                                       \
                entry = CardListScreen.text_line;                                                             \
                if (entry + 12 < CardListScreen.text_lines)                                                   \
                    PushCardListCommand(LIST_COMMAND_SCROLL_DESCRIPTION, entry + 1, 0, 0);                    \
                break;                                                                                        \
        }                                                                                                     \
    }

#define IS_DECK_EDITOR_SCREEN \
    (CardListData.screen == LIST_SCREEN_DECK_EDITOR || CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR)

/* what left and right share: `new_group` is the group beside `entry`, `at_side` tells that no card is left on that
   side, `move` is the step, `views` the cases that show the other list, and the boxes take `get_x`'s choice */
#define DEFINE_LIST_PRESS_SIDE(name, is_deck, new_group, at_side, move, views, get_menu_entry, get_deck_part, get_order) \
    void name(void) {                                                                                                    \
        u16 entry, column;                                                                                               \
                                                                                                                         \
        switch (CardListScreen.mode) {                                                                                   \
            case LIST_MODE_GROUPS:                                                                                       \
                entry = ACTIVE_LIST.group;                                                                               \
                new_group;                                                                                               \
                PushCardListCommand(LIST_COMMAND_SHOW_GROUP, entry, 0, 0);                                               \
                break;                                                                                                   \
            case LIST_MODE_CARDS:                                                                                        \
                IF(is_deck)(if (LIST_IS_BUSY) return;)                                                                   \
                if (ACTIVE_SCROLL.as_pictures) {                                                                         \
                    column = ACTIVE_SCROLL.cursor % CARDS_IN_ROW(7, 9, 14, );                                            \
                    entry = ACTIVE_ENTRY;                                                                                \
                    if (!(at_side)) {                                                                                    \
                        PushCardListCommand(LIST_COMMAND_MOVE_CURSOR, entry move, 0, 0);                                 \
                        break;                                                                                           \
                    }                                                                                                    \
                }                                                                                                        \
            case LIST_MODE_EMPTY:                                                                                        \
                if (IS_DECK_EDITOR_SCREEN) {                                                                             \
                    switch (CardListScreen.view) { views }                                                               \
                }                                                                                                        \
                break;                                                                                                   \
            case LIST_MODE_MENU:                                                                                         \
                PushCardListCommand(LIST_COMMAND_CHOOSE_MENU_ENTRY,                                                      \
                                    (u8)get_menu_entry() | CardListScreen.lower_menu_half << 8, 0, 0);                   \
                break;                                                                                                   \
            IF(is_deck)(                                                                                                 \
            case LIST_MODE_DECK_PARTS:                                                                                   \
                entry = get_deck_part();                                                                                 \
                PushCardListCommand(LIST_COMMAND_CHOOSE_DECK_PART, entry, 0, 0);                                         \
                break;                                                                                                   \
            )                                                                                                            \
            case LIST_MODE_SORT_BOX:                                                                                     \
                entry = get_order();                                                                                     \
                PushCardListCommand(LIST_COMMAND_CHOOSE_SORT_ORDER, entry, 0, 0);                                        \
                break;                                                                                                   \
        }                                                                                                                \
    }

#define VIEWS_TO_THE_LEFT                                                                          \
    case LIST_VIEW_SECOND:                                                                         \
        PushCardListCommand(LIST_COMMAND_VIEW_BOTH, 0, 0, 0);                                      \
        break;                                                                                     \
    case LIST_VIEW_BOTH:                                                                           \
        if (CardListData.active_list == 1) PushCardListCommand(LIST_COMMAND_SWITCH_LIST, 0, 0, 0); \
        else PushCardListCommand(LIST_COMMAND_VIEW_FIRST, 0, 0, 0);                                \
        break;
#define VIEWS_TO_THE_RIGHT                                                                         \
    case LIST_VIEW_FIRST:                                                                          \
        PushCardListCommand(LIST_COMMAND_VIEW_BOTH, 0, 0, 0);                                      \
        break;                                                                                     \
    case LIST_VIEW_BOTH:                                                                           \
        if (CardListData.active_list == 0) PushCardListCommand(LIST_COMMAND_SWITCH_LIST, 1, 0, 0); \
        else PushCardListCommand(LIST_COMMAND_VIEW_SECOND, 0, 0, 0);                               \
        break;

#define LAST_GROUP  (HasFusionGroups() ? FUSION_CARD_GROUPS - 1 : CARD_GROUPS - 1)
#define GROUP_COUNT (HasFusionGroups() ? FUSION_CARD_GROUPS : CARD_GROUPS)

#define DEFINE_LIST_PRESS_LEFT(name, is_deck)                                                                \
    DEFINE_LIST_PRESS_SIDE(name, is_deck, if (entry != 0) entry--; else entry = LAST_GROUP, column == 0, -1, \
                           VIEWS_TO_THE_LEFT, GetPreviousShownMenuEntry, GetPreviousDeckPart, GetPreviousSortOrder)
#define DEFINE_LIST_PRESS_RIGHT(name, is_deck)                                                          \
    DEFINE_LIST_PRESS_SIDE(name, is_deck, entry = (entry + 1) % GROUP_COUNT,                            \
                           entry >= ACTIVE_GROUP_COUNT - 1 || column >= CARDS_IN_ROW(7, 9, 14, -1), +1, \
                           VIEWS_TO_THE_RIGHT, GetNextShownMenuEntry, GetNextDeckPart, GetNextSortOrder)
/* clang-format on */

#endif
