#ifndef GAME_CARD_LIST_H
#define GAME_CARD_LIST_H

#include "global.h"
#include "game/card.h"
#include "structs/CardListScreen.h"
#include "structs/CardStatText.h"

/* the order of entries a and b of a list: negative, 0 or positive */
typedef s32 (*CompareCardListEntries)(u16 list, s32 a, s32 b);

extern const CompareCardListEntries card_list_sorts[];

/* what the card list is asked to do, one command after the other (F_08087E6C runs them) */
struct CardListQueue
{
    u8 unk_0_0:1; /* a box is opening or closing */
    u8 unk_0_1:1; /* a menu is open (F_080B5AA0) */
    u8 unk_0_2:1;
    u16 first:8 __attribute__((packed));
    u32 end:8;
    u32 unk_0_19:13;
    struct
    {
        u8 command;
        u8 unk_1;
        u16 args[2];
        u8 unk_6[2];
    } commands[32]; /* used in a ring */
    u8 step;        /* of the running command */
    u8 unk_105[3];
};

extern struct CardListQueue CardListQueue;

/* opens a box of the card list in 9 frames (draw gets 0..8), then goes on with `next` (CardListScreen.unk_1818_1) */
#define DEFINE_OPEN_LIST_BOX(name, init, draw, next)  \
    void init(void);                                  \
    void draw(u32 frame);                             \
                                                      \
    s32 name(void) {                                  \
        switch (CardListScreen.unk_1901) {            \
            case 0:                                   \
                init();                               \
                CardListQueue.unk_0_0 = 1;            \
                CardListScreen.unk_1902 = 0;          \
                CardListScreen.unk_1901++;            \
                draw(0);                              \
                break;                                \
            case 1:                                   \
                if (CardListScreen.unk_1902 > 8) {    \
                    CardListScreen.unk_1818_1 = next; \
                    CardListQueue.unk_0_0 = 0;        \
                    CardListScreen.unk_1901 = 0;      \
                    CardListScreen.unk_1902 = 0;      \
                    return 1;                         \
                }                                     \
                draw(CardListScreen.unk_1902++);      \
                break;                                \
        }                                             \
        return 0;                                     \
    }

/* sort keys: a monster's ATK or DEF; the cards without a number go last, by kind */
#define DEFINE_STAT_SORT_KEY(name, stat, STAT)                          \
    extern const u16 card_total_number;                                 \
    u16 HasVariableAtkDef(u32 card);                                    \
    u32 F_080DD924(u32 card); /* the card's record in card_stat_text */ \
                                                                        \
    s32 name(u16 card) {                                                \
        if (card > card_total_number || card == 0) return -4;           \
        switch ((s32)CARD_STATS_RACE(card_stats[card])) {               \
            case TYPE_SPELL:                                            \
                return -2;                                              \
            case TYPE_TRAP:                                             \
                return -3;                                              \
        }                                                               \
        if (HasVariableAtkDef(card)) {                                  \
            u32 n = F_080DD924(card);                                   \
            const struct CardStatText *text = card_stat_text;           \
                                                                        \
            if (text[n].stat[0] == '?') return -1;                      \
        }                                                               \
        return CARD_STATS_##STAT(card_stats[card]) * 10;                \
    }

/* unk_18DE_0 is 0 or 1 while the box DrawPasswordCard draws stands still and 2..5 while it slides (F_080B8BA8);
   the code tests the whole halfword */
struct CardListBoxState
{
    u8 unk_0[0x18DE];
    u16 state;
};
#define CARD_LIST_BOX_MOVING (((struct CardListBoxState *)&CardListScreen)->state > 1)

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
        if (CardListQueue.unk_0_0) return;                                                           \
        if (CardListScreen.text_box_shown) return;                                                   \
        if (CardListQueue.unk_0_1) return;                                                           \
        idle();                                                                                      \
        if (CARD_LIST_BOX_MOVING) return;                                                            \
        TAKE_KEY(keys_pressed, KEY_L, on_l);                                                         \
        TAKE_KEY(keys_released, KEY_R, on_r_released);                                               \
        TAKE_KEY(keys_pressed, KEY_R, on_r);                                                         \
        if (CardListScreen.unk_180C_10) TAKE_KEY(keys_held, KEY_R, on_r_held);                       \
        TAKE_KEY(keys_pressed, KEY_A, on_a);                                                         \
        TAKE_KEY(keys_released, KEY_B, on_b_released);                                               \
        if (CardListScreen.unk_180C_9) TAKE_KEY(keys_held, KEY_B, on_b_held);                        \
        TAKE_KEY(keys_pressed, KEY_B, on_b);                                                         \
        TAKE_KEY(keys_pressed, KEY_START, on_start);                                                 \
        MOVE_ON_KEY(KEY_UP, up);                                                                     \
        MOVE_ON_KEY(KEY_DOWN, down);                                                                 \
        MOVE_ON_KEY(KEY_LEFT, left);                                                                 \
        MOVE_ON_KEY(KEY_RIGHT, right);                                                               \
    }

/* the scroll bar's keys while a button is held: a 36th of the list per press; `stop` ends it when the button is let go */
#define DEFINE_SCROLL_BAR_KEYS(name, stop)                                             \
    void F_080B4F80(u32 entry);                                                        \
    void F_080B50B4(u32 entry);                                                        \
    void PlaySfx(u32 id);                                                              \
                                                                                       \
    void name(void) {                                                                  \
        s32 moved = 0;                                                                 \
        u16 entry = CardListScreen.unk_18EC;                                           \
        u16 count = CardListData.unk_0[0].unk_12C0[CardListData.unk_0[0].unk_70C0_12]; \
        u16 step = count / 36u;                                                        \
                                                                                       \
        if (step == 0) step = 1;                                                       \
        if (SysState.keys_pressed & KEY_UP) {                                          \
            if (entry >= step) {                                                       \
                F_080B4F80(entry - step);                                              \
                moved = 1;                                                             \
            } else if (entry != 0) {                                                   \
                F_080B4F80(0);                                                         \
                moved = 1;                                                             \
            }                                                                          \
        }                                                                              \
        if (SysState.keys_pressed & KEY_DOWN) {                                        \
            if (entry < count - step) {                                                \
                F_080B4F80(entry + step);                                              \
                moved = 1;                                                             \
            } else if (entry < count - 1) {                                            \
                F_080B4F80(count - 1);                                                 \
                moved = 1;                                                             \
            }                                                                          \
        }                                                                              \
        if (moved) PlaySfx(SOUND_CURSOR);                                              \
        if (!(SysState.keys_held & KEY_B)) {                                           \
            F_080B50B4(CardListScreen.unk_18EC);                                       \
            stop;                                                                      \
            PlaySfx(SOUND_CONFIRM);                                                    \
        }                                                                              \
    }

#endif
