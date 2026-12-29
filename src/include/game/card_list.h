#ifndef GAME_CARD_LIST_H
#define GAME_CARD_LIST_H

#include "global.h"
#include "game/card.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/CardStatText.h"

/* the order of entries a and b of a list: negative, 0 or positive */
typedef s32 (*CompareCardListEntries)(u16 list, s32 a, s32 b);

extern const CompareCardListEntries card_list_sorts[];

/* the one of the two lists the keys act on, and where it is scrolled to */
#define ACTIVE_LIST        CardListData.lists[CardListData.active_list]
#define ACTIVE_SCROLL      CardListScreen.scroll[CardListData.active_list]
#define ACTIVE_ENTRY       (ACTIVE_SCROLL.top + ACTIVE_SCROLL.cursor)
#define ACTIVE_GROUP_COUNT ACTIVE_LIST.group_counts[ACTIVE_LIST.group]

enum CardListCommand
{
    LIST_COMMAND_FADE_IN = 0,
    LIST_COMMAND_CHOOSE_GROUP = 1,
    LIST_COMMAND_SHOW_GROUP = 2,
    LIST_COMMAND_SORT = 3,
    LIST_COMMAND_SHOW_DECK_PART = 4,
    LIST_COMMAND_CHOOSE_CARD = 5,
    LIST_COMMAND_MOVE_CURSOR = 6,
    LIST_COMMAND_SWITCH_LIST = 7,
    LIST_COMMAND_VIEW_FIRST = 8,
    LIST_COMMAND_VIEW_BOTH = 9,
    LIST_COMMAND_VIEW_SECOND = 10,
    LIST_COMMAND_SHOW_DECKS = 11,
    LIST_COMMAND_SHOW_DETAILS = 12,
    LIST_COMMAND_OPEN_DESCRIPTION = 13,
    LIST_COMMAND_SCROLL_DESCRIPTION = 14,
    LIST_COMMAND_CLOSE_DESCRIPTION = 15,
    LIST_COMMAND_OPEN_SCROLL_BAR = 16,
    LIST_COMMAND_MOVE_SCROLL_BAR = 17,
    LIST_COMMAND_CLOSE_SCROLL_BAR = 18,
    LIST_COMMAND_OPEN_MENU = 19,
    LIST_COMMAND_CHOOSE_MENU_ENTRY = 20,
    LIST_COMMAND_RUN_MENU_ENTRY = 21,
    LIST_COMMAND_CLOSE_MENU = 22,
    LIST_COMMAND_ADD_TO_DECK = 23,
    LIST_COMMAND_REMOVE_FROM_DECK = 24,
    LIST_COMMAND_SHOW_RELATED_ENTRY = 25,
    LIST_COMMAND_HIDE_RELATED_ENTRY = 26,
    LIST_COMMAND_OPEN_SORT_BOX = 27,
    LIST_COMMAND_CHOOSE_SORT_ORDER = 28,
    LIST_COMMAND_CLOSE_SORT_BOX = 29,
    LIST_COMMAND_OPEN_DECK_PARTS = 30,
    LIST_COMMAND_CHOOSE_DECK_PART = 31,
    LIST_COMMAND_CLOSE_DECK_PARTS = 32,
    LIST_COMMAND_CHANGE_DECK = 33,
    LIST_COMMAND_EDIT_DECK = 34,
    LIST_COMMAND_LEAVE = 35,
    LIST_COMMAND_ASK_TO_LEAVE = 36,
    LIST_COMMAND_START_TUTORIAL = 37,
    LIST_COMMAND_SHOW_TUTORIAL_HAND = 38,
    LIST_COMMAND_TOGGLE_CARD = 39,
    LIST_COMMAND_MOVE_CARD = 40,
    LIST_COMMAND_ADD_COUNTER = 41,
    LIST_COMMAND_REMOVE_COUNTER = 42,
    LIST_COMMAND_LOOK_AT_FIELD = 43,
} __attribute__((packed));

/* with the key LIST_COMMAND_SORT sorts by */
#define SORT_DESCENDING              0x8000
#define SORT_ORDER(argument)         ((argument) & (SORT_DESCENDING - 1))
#define SORT_IS_DESCENDING(argument) ((argument) >> 15)

/* the entries of a card list's menu, by their picture; the bits of CardListScreen.menu_entries */
enum ListMenuEntry
{
    LIST_MENU_MOVE_CARD = 0,
    LIST_MENU_EDIT_DECK = 1,
    /* the first two in a duel's list that is put in order */
    LIST_MENU_MOVE_UP = 0,
    LIST_MENU_MOVE_DOWN = 1,
    LIST_MENU_CHOOSE = 2,
    LIST_MENU_GROUPS = 3,
    LIST_MENU_SORT = 4,
    LIST_MENU_PICTURES = 5, /* pictures or names */
    LIST_MENU_FINISH = 6,
    LIST_MENU_DECK_PARTS = 7,
    LIST_MENU_DECKS = 8,
    LIST_MENU_COPY_DECK = 9,
    LIST_MENU_ERASE_DECK = 10,
    LIST_MENU_NAME_DECK = 11,
    LIST_MENU_CARD_SETTINGS = 12,
    LIST_MENU_LEAVE = 13,
    LIST_MENU_LOOK_AT_FIELD = 14,
    LIST_MENU_RESTORE_ORDER = 15,
};

#define SHOW_MENU_ENTRY(entry) CardListScreen.menu_entries |= MASK_BIT(entry)
#define HIDE_MENU_ENTRY(entry) CardListScreen.menu_entries &= ~MASK_BIT(entry)

/* while the menu's chosen entry is not shown, the first one that is */
static inline void ChooseShownMenuEntry(void) {
    s32 i;

    if (CardListScreen.menu_entries >> CardListScreen.menu_entry & 1) return;
    for (i = 0; i < 16; i++) {
        if (CardListScreen.menu_entries >> i & 1) {
            CardListScreen.menu_entry = i;
            break;
        }
    }
}

/* what the card list is asked to do, one command after the other (RunDuelListCommands runs them) */
struct CardListQueue
{
    u8 box_moving:1;
    u8 dialog_open:1; /* RunListDialog instead of commands and keys */
    u8 unused_0_2:1;  /* read by RunTutorialStep; never set (always 0) */
    u16 first:8 __attribute__((packed));
    u16 end:8 __attribute__((packed));
    u32 unused_0_19:13; /* padding of the header word */
    struct
    {
        enum CardListCommand command;
        u8 unused_1; /* alignment before args */
        u16 args[3];
    } commands[32];   /* used in a ring */
    u8 step;          /* of the running command */
    u8 unused_105[3]; /* padding to 4 bytes */
};

extern struct CardListQueue CardListQueue;

/* opens or closes the dialog of CardListScreen.mode; the commands that wait are forgotten */
#define SET_LIST_DIALOG_OPEN(open)    \
    CardListQueue.dialog_open = open; \
    CardListQueue.end = 0;            \
    CardListQueue.first = 0

/* the option picker is there only while the text box above it is; `step` is the box's before RunTextBox */
#define SHOW_PICKER_WITH_BOX(step)                      \
    if (step != SysState.text_box->step) {              \
        switch (step) {                                 \
            case TEXT_BOX_SLIDE_IN:                     \
                ShowPickerWindow();                     \
                CardListScreen.option_picker_shown = 1; \
                break;                                  \
            case TEXT_BOX_SHOWN:                        \
                HidePickerWindow();                     \
                CardListScreen.option_picker_shown = 0; \
                break;                                  \
        }                                               \
    }

/* the one that is running */
#define LIST_COMMAND CardListQueue.commands[CardListQueue.first]
#define END_LIST_COMMAND()                                \
    CardListQueue.first = (CardListQueue.first + 1) % 32; \
    CardListQueue.step = 0

/* the messages in the middle of the list */
enum CardListMessage
{
    LIST_MESSAGE_DECK_NOT_EDITABLE = 0,
    LIST_MESSAGE_TOO_FEW_RELATED_CARDS = 1,
    LIST_MESSAGE_CANNOT_MOVE_RELATED_CARDS = 2,
    LIST_MESSAGE_TOO_FEW_CARDS_IN_DECK = 3,
    LIST_MESSAGE_CANNOT_CHANGE_CARD_COUNT = 4,
    LIST_MESSAGE_TOO_MANY_LIMITED_CARDS = 5,
    LIST_MESSAGE_SELECT_CARD = 6,
    LIST_MESSAGE_SELECT_ANTE = 7,
};

/* the number of cards in a row of pictures in the shown view (`less` is subtracted) */
#define CARDS_IN_ROW(both, small, single, less)                     \
    (CardListScreen.view == LIST_VIEW_BOTH             ? both less  \
     : CardListScreen.view == LIST_VIEW_SMALL_PICTURES ? small less \
                                                       : single less)

/* the same number, for dividing by it: old_agbcc puts the division into each arm, in the order they are written */
#define CARDS_PER_ROW \
    (CardListScreen.view != LIST_VIEW_BOTH ? CardListScreen.view == LIST_VIEW_SMALL_PICTURES ? 9 : 14 : 7)

#define FORGET_HELD_BUTTONS()         \
    CardListScreen.r_pressed = 0;     \
    CardListScreen.b_pressed = 0;     \
    CardListScreen.r_held_frames = 0; \
    CardListScreen.b_held_frames = 0

/* the first entry of the deck editor's menu can have two halves, one above the other: this bit in the argument of
   LIST_COMMAND_CHOOSE_MENU_ENTRY chooses the lower one */
#define LOWER_MENU_HALF 0x100

/* opens a box of the card list in 9 frames (draw gets 0..8), then goes on with `next` (CardListScreen.mode) */
#define DEFINE_OPEN_LIST_BOX(name, init, draw, next) \
    void init(void);                                 \
    void draw(u32 frame);                            \
                                                     \
    s32 name(void) {                                 \
        switch (CardListScreen.box_step) {           \
            case 0:                                  \
                init();                              \
                CardListQueue.box_moving = 1;        \
                CardListScreen.box_frame = 0;        \
                CardListScreen.box_step++;           \
                draw(0);                             \
                break;                               \
            case 1:                                  \
                if (CardListScreen.box_frame > 8) {  \
                    CardListScreen.mode = next;      \
                    CardListQueue.box_moving = 0;    \
                    CardListScreen.box_step = 0;     \
                    CardListScreen.box_frame = 0;    \
                    return 1;                        \
                }                                    \
                draw(CardListScreen.box_frame++);    \
                break;                               \
        }                                            \
        return 0;                                    \
    }

/* sort keys: a monster's ATK or DEF; the cards without a number go last, by kind */
#define DEFINE_STAT_SORT_KEY(name, stat, STAT)                            \
    extern const u16 card_total_number;                                   \
    u16 HasVariableAtkDef(u32 card);                                      \
    u32 FindStatText(u32 card); /* the card's record in card_stat_text */ \
                                                                          \
    s32 name(u16 card) {                                                  \
        if (card > card_total_number || card == 0) return -4;             \
        switch ((s32)CARD_STATS_RACE(card_stats[card])) {                 \
            case TYPE_SPELL:                                              \
                return -2;                                                \
            case TYPE_TRAP:                                               \
                return -3;                                                \
        }                                                                 \
        if (HasVariableAtkDef(card)) {                                    \
            u32 n = FindStatText(card);                                   \
            const struct CardStatText *text = card_stat_text;             \
                                                                          \
            if (text[n].stat[0] == '?') return -1;                        \
        }                                                                 \
        return CARD_STATS_##STAT(card_stats[card]) * 10;                  \
    }

#define CHOSEN_CARD_MOVES (CardListScreen.card_motion > CARD_MOTION_SHOWN)

/* calls the handler of a key; one that returns non-zero took the key press, and the function is done */
#define TAKE_KEY(keys, key, handler) \
    if (SysState.keys & (key) && handler()) return
#define MOVE_ON_KEY(key, move) \
    if (SysState.keys_pressed & (key)) move()

/* what the keys do in a card list while no box or menu is open */
#define DEFINE_CARD_LIST_KEYS(name, idle, on_l, on_r_released, on_r, on_r_held, on_a, on_b_released, \
                              on_b_held, on_b, on_start, up, down, left, right)                      \
    void idle(void), up(void), down(void), left(void), right(void);                                  \
    u16 on_l(void), on_r_released(void), on_r(void), on_r_held(void), on_a(void);                    \
    u16 on_b_released(void), on_b_held(void), on_b(void), on_start(void);                            \
                                                                                                     \
    void name(void) {                                                                                \
        if (CardListQueue.box_moving) return;                                                        \
        if (CardListScreen.text_box_shown) return;                                                   \
        if (CardListQueue.dialog_open) return;                                                       \
        idle();                                                                                      \
        if (CHOSEN_CARD_MOVES) return;                                                               \
        TAKE_KEY(keys_pressed, KEY_L, on_l);                                                         \
        TAKE_KEY(keys_released, KEY_R, on_r_released);                                               \
        TAKE_KEY(keys_pressed, KEY_R, on_r);                                                         \
        if (CardListScreen.r_pressed) TAKE_KEY(keys_held, KEY_R, on_r_held);                         \
        TAKE_KEY(keys_pressed, KEY_A, on_a);                                                         \
        TAKE_KEY(keys_released, KEY_B, on_b_released);                                               \
        if (CardListScreen.b_pressed) TAKE_KEY(keys_held, KEY_B, on_b_held);                         \
        TAKE_KEY(keys_pressed, KEY_B, on_b);                                                         \
        TAKE_KEY(keys_pressed, KEY_START, on_start);                                                 \
        MOVE_ON_KEY(KEY_UP, up);                                                                     \
        MOVE_ON_KEY(KEY_DOWN, down);                                                                 \
        MOVE_ON_KEY(KEY_LEFT, left);                                                                 \
        MOVE_ON_KEY(KEY_RIGHT, right);                                                               \
    }

/* the scroll bar's keys while a button is held: a 36th of the list per press; `stop` ends it when the button is let go */
#define DEFINE_SCROLL_BAR_KEYS(name, stop)                                           \
    void MoveListScrollBar(u32 entry);                                               \
    void CloseListScrollBar(u32 entry);                                              \
    void PlaySfx(u32 id);                                                            \
                                                                                     \
    void name(void) {                                                                \
        s32 moved = 0;                                                               \
        u16 entry = CardListScreen.scroll_bar_entry;                                 \
        u16 count = CardListData.lists[0].group_counts[CardListData.lists[0].group]; \
        u16 step = count / 36u;                                                      \
                                                                                     \
        if (step == 0) step = 1;                                                     \
        if (SysState.keys_pressed & KEY_UP) {                                        \
            if (entry >= step) {                                                     \
                MoveListScrollBar(entry - step);                                     \
                moved = 1;                                                           \
            } else if (entry != 0) {                                                 \
                MoveListScrollBar(0);                                                \
                moved = 1;                                                           \
            }                                                                        \
        }                                                                            \
        if (SysState.keys_pressed & KEY_DOWN) {                                      \
            if (entry < count - step) {                                              \
                MoveListScrollBar(entry + step);                                     \
                moved = 1;                                                           \
            } else if (entry < count - 1) {                                          \
                MoveListScrollBar(count - 1);                                        \
                moved = 1;                                                           \
            }                                                                        \
        }                                                                            \
        if (moved) PlaySfx(SOUND_CURSOR);                                            \
        if (!(SysState.keys_held & KEY_B)) {                                         \
            CloseListScrollBar(CardListScreen.scroll_bar_entry);                     \
            stop;                                                                    \
            PlaySfx(SOUND_CONFIRM);                                                  \
        }                                                                            \
    }

/* the two rows of a title `width` tiles wide, drawn at tile `first` */
#define PUT_TITLE_CELLS(cell, first)              \
    tile = first;                                 \
    for (i = 0; i < width; i++) *cell++ = tile++; \
    cell += 32 - width;                           \
    for (i = 0; i < width; i++) *cell++ = tile++

#endif
