#ifndef DUEL_STATE_H
#define DUEL_STATE_H

#include "structs/CardListData.h"
#include "structs/CardPosition.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
/* what the duel screen is showing (DuelState.screen_state, run by RunDuelScreenState) */
enum DuelScreenState
{
    DUEL_SCREEN_SELECT = 1, /* parameter: the player, zone and card to put the cursor on */
    DUEL_SCREEN_UNK_2 = 2,
    DUEL_SCREEN_HIGHLIGHT = 3, /* parameter: a bit per field zone, 11 for each player */
    DUEL_SCREEN_CARD_MOVE = 4, /* ShowCardMove */
    DUEL_SCREEN_UNK_5 = 5, /* parameter 3: at a card's position; player + 4 without one: a deck is shuffled */
    DUEL_SCREEN_UNK_6 = 6,
    DUEL_SCREEN_UNK_7 = 7,
    DUEL_SCREEN_BLOCK_ZONE = 8, /* parameter: the zone, 1 to block or 0 to free it in the high halfword */
    DUEL_SCREEN_PHASE = 9,      /* parameter: enum Phase, the player in the high halfword */
    DUEL_SCREEN_BATTLE_PHASE = 10,
    /* RunDuelTextScreen */
    DUEL_SCREEN_WIN = 11,
    DUEL_SCREEN_LOSE = 12,
    DUEL_SCREEN_DRAW = 13,
    DUEL_SCREEN_RESULT_PLAYER_1 = 14,
    DUEL_SCREEN_RESULT_PLAYER_0 = 15,
    DUEL_SCREEN_TIME_UP = 16,
    DUEL_SCREEN_ATTACK = 17,
    DUEL_SCREEN_DIRECT_ATTACK = 18,
    DUEL_SCREEN_CHAIN = 19,
    DUEL_SCREEN_JUST_A_MOMENT = 20,
    DUEL_SCREEN_SURRENDER = 21,
    DUEL_SCREEN_DUEL = 22, /* the start of the duel */
    DUEL_SCREEN_UNK_23 = 23,
    DUEL_SCREEN_SHOW_CARD = 24,
    DUEL_SCREEN_MESSAGE = 25, /* parameter: the text */
    DUEL_SCREEN_UNK_26 = 26,
    DUEL_SCREEN_CUT_IN = 27, /* unk_4: the character */
    DUEL_SCREEN_UNK_28 = 28,
    DUEL_SCREEN_UNK_29 = 29,
    DUEL_SCREEN_UNK_30 = 30,
    DUEL_SCREEN_LIFE_POINTS = 31, /* parameter: the change */
    DUEL_SCREEN_FIELD = 32,       /* parameter: the new Field Spell */
    DUEL_SCREEN_COIN_CALL = 33,   /* a coin toss that one side was called for */
    DUEL_SCREEN_COINS = 34,
    DUEL_SCREEN_DIE = 35,
    DUEL_SCREEN_UNK_36 = 36,
    DUEL_SCREEN_DESTINY_BOARD = 37,   /* parameter: the letter, 5 wins the duel */
    DUEL_SCREEN_FINAL_COUNTDOWN = 38, /* parameter: the turn, 20 wins the duel */
};

struct DuelState
{
    u8 unk_0_0:4;
    u32 unk_0_4:8;
    u8 screen_running:1; /* until the screen state has ended */
    u32 screen_state:7;  /* enum DuelScreenState */
    u32 unk_0_20:12;
    u16 unk_4;
    u8 unk_6[2];
    u32 screen_param;
    u16 screen_card; /* card number */
    u8 screen_step;  /* these two start at 0 in each state */
    u8 screen_substep;
    struct CardPosition screen_from;
    struct CardPosition screen_to;
    u8 unk_18_0:1;
    u32 unk_18_1:4;
    u16 unk_18_5:4;
    u32 unk_18_9:16;
    u32 unk_18_25:7;
    u32 unk_1C_0:9;
    u32 unk_1C_9:8;
    u32 unk_1C_17:13;
    u32 unk_1C_30:4 __attribute__((packed)); /* 0 when a card list opens */
    u16 unk_20_2:4;
    u16 unk_20_6:8;
    u16 unk_20_14:2;
    u8 unk_22[2];
    struct CardListEntry chosen[256]; /* the cards chosen in a card list (InitEffectDialogue) */
    u32 unk_424;
    u32 unk_428_0:6;
    u16 unk_428_6:7; /* the level of ChainBanner */
    u32 unk_428_13:8;
    u32 unk_428_21:11;
    u32 unk_42C_0:5;
    u32 unk_42C_5:12;
    u32 unk_42C_17:15;
    u32 unk_430;
    u32 unk_434_0:12;
    u32 unk_434_12:8;
    u32 unk_434_20:4;
    u8 unk_437_0:4;
    u8 unk_437_4:4; /* 1..12 (F_0809B9AC) */
    u8 unk_438_0:2;
    u8 unk_438_2:4;
    u16 unk_438_6:4;
    u16 unk_438_10:6;
    u8 unk_43A[0x202];
    u16 unk_63C_0:6;
    u16 unk_63C_6:2;
    u8 unk_63D;
    u8 unk_63E;
    u8 unk_63F[0x11];
}; /* size 0x650 */

extern struct DuelState DuelState;

#endif
