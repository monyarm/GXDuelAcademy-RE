#ifndef DUEL_STATE_H
#define DUEL_STATE_H

#include "structs/CardEffectArgs.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardPosition.h"

/* what the duel screen is showing (DuelState.screen_state, run by RunDuelScreenState) */
enum DuelScreenState
{
    DUEL_SCREEN_SELECT = 1, /* parameter: the player, zone and card to put the cursor on */
    DUEL_SCREEN_UNK_2 = 2,
    DUEL_SCREEN_HIGHLIGHT = 3, /* parameter: a bit per field zone, 11 for each player */
    DUEL_SCREEN_CARD_MOVE = 4,
    DUEL_SCREEN_CARD_ANIMATION = 5, /* parameter: enum CardAnimation */
    DUEL_SCREEN_CARD_CUT_IN = 6,    /* parameter: the location, enum CardCutIn in the high halfword */
    DUEL_SCREEN_PUT_TOKEN = 7,
    DUEL_SCREEN_BLOCK_ZONE = 8, /* parameter: the zone, 1 to block or 0 to free it in the high halfword */
    DUEL_SCREEN_PHASE = 9,      /* parameter: enum Phase, the player in the high halfword */
    DUEL_SCREEN_BATTLE_PHASE = 10,

    DUEL_SCREEN_WIN = 11,
    DUEL_SCREEN_LOSE = 12,
    DUEL_SCREEN_DRAW = 13,
    DUEL_SCREEN_TIMED_WON = 14,
    DUEL_SCREEN_TIMED_LOST = 15,
    DUEL_SCREEN_TIME_UP = 16,
    DUEL_SCREEN_ATTACK = 17,
    DUEL_SCREEN_DIRECT_ATTACK = 18,
    DUEL_SCREEN_CHAIN = 19,
    DUEL_SCREEN_JUST_A_MOMENT = 20,
    DUEL_SCREEN_SURRENDER = 21,
    DUEL_SCREEN_DUEL = 22,
    DUEL_SCREEN_DUEL_NUMBER = 23, /* parameter: the duels of the match played before */
    DUEL_SCREEN_SHOW_CARD = 24,
    DUEL_SCREEN_MESSAGE = 25, /* parameter: the text */
    DUEL_SCREEN_FULL_TEXT = 26,
    DUEL_SCREEN_CUT_IN = 27,
    DUEL_SCREEN_DUELIST_SPEAKS = 28,
    DUEL_SCREEN_MATCH_RESULT = 29, /* parameter: enum DuelResult of the last duel */
    DUEL_SCREEN_FIELD_LAYOUT = 30,
    DUEL_SCREEN_LIFE_POINTS = 31, /* parameter: the change */
    DUEL_SCREEN_FIELD = 32,       /* parameter: the new Field Spell */
    DUEL_SCREEN_COIN_CALL = 33,   /* a coin toss that one side was called for */
    DUEL_SCREEN_COINS = 34,
    DUEL_SCREEN_DIE = 35,
    DUEL_SCREEN_EXODIA = 36,
    DUEL_SCREEN_DESTINY_BOARD = 37,   /* parameter: the letter, 5 wins the duel */
    DUEL_SCREEN_FINAL_COUNTDOWN = 38, /* parameter: the turn, 20 wins the duel */
};

/* why RunCardCutIn shows a card */
enum CardCutIn
{
    CUT_IN_HAND_CARD = 0,
    CUT_IN_SUMMONED = 1, /* or flipped face-up */
    CUT_IN_UNUSED_2 = 2,
    CUT_IN_DECK_TOP_CARD = 3,
    CUT_IN_UNUSED_4 = 4,
    CUT_IN_TO_GRAVEYARD = 5, /* the card falls apart */
    CUT_IN_UNUSED_6 = 6,
    CUT_IN_SUMMON_FROM_HAND = 7,
    CUT_IN_HIGHLIGHT = 8,
    CUT_IN_CARD = 9,
};
typedef enum CardCutIn CardCutIn16 __attribute__((mode(HI)));
typedef enum DuelScreenState DuelScreenState16 __attribute__((mode(HI)));

/* what the player can do with a card; DuelState.commands has a bit for each */
enum CardCommand
{
    COMMAND_DETAILS = 1,
    COMMAND_DEFENSE_POSITION = 2,
    COMMAND_ATTACK_POSITION = 3,
    COMMAND_FLIP_SUMMON = 4,
    COMMAND_SET = 5,
    COMMAND_SUMMON = 6,
    COMMAND_ACTIVATE = 7,
    COMMAND_ATTACK = 8,
    COMMAND_DRAW = 9,
    COMMAND_SURRENDER = 10,
    COMMAND_FUSION = 11,
    COMMAND_SPECIAL_SUMMON = 12,
    COMMAND_ACTIVATION_SETTING = 13,
    CARD_COMMAND_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));

/* the parameter of DUEL_SCREEN_CARD_ANIMATION; the first two are also how a card leaves the field before it travels on */
enum CardAnimation
{
    CARD_ANIMATION_BREAK = 1,
    CARD_ANIMATION_VANISH = 2,
    CARD_ANIMATION_NEGATED = 3,
    CARD_ANIMATION_SHUFFLE = 4,   /* + the player */
    CARD_ANIMATION_TURN_PASS = 6, /* + the player */
};

/* what covers the field (RunDuelOverlay); each has its own step below */
enum DuelOverlay
{
    OVERLAY_NONE = 0,
    OVERLAY_CARD_DETAILS = 1,
    OVERLAY_CARD_LIST = 2,
    OVERLAY_CHAIN = 3,
    OVERLAY_ACTIVATION_SETTINGS = 4,
    OVERLAY_OPTIONS = 5,
    OVERLAY_SETUP = 6, /* who goes first, and of a link duel its kind */
    OVERLAY_RESULTS = 7,
    OVERLAY_LINK_ERROR = 8,
    OVERLAY_LATER = 9, /* "After a few turns..." of the puzzle demos */
} __attribute__((packed));

/* what is asked before a duel (game/duel_setup.h) */
enum SetupPrompt
{
    SETUP_TRANSMITTING = 1,
    SETUP_COIN_CALL,
    SETUP_TURN_ORDER,
    SETUP_OPPONENT_TURN_ORDER,
    /* a link duel: the parent decides on the settings, then the coin says who chooses the turn order */
    SETUP_DUEL_TYPE,
    SETUP_TIME_LIMIT,
    SETUP_CONFIRMATION,
    SETUP_LINK_OPPONENT_COIN_CALL,
    SETUP_LINK_COIN_CALL,
    SETUP_LINK_TURN_ORDER,
    SETUP_LINK_OPPONENT_TURN_ORDER,
    SETUP_TRANSMITTING_ALL,
} __attribute__((packed));
typedef enum SetupPrompt SetupPrompt16 __attribute__((mode(HI)));

struct DuelState
{
    enum DuelOverlay overlay:4;
    u32 unused_0_4:8;
    u8 screen_running:1; /* until the screen state has ended */
    enum DuelScreenState screen_state:7 __attribute__((packed));
    u32 unused_0_20:12;
    u16 screen_duelist; /* whose portrait or cut-in it shows, 0 for none; which picture << 8 */
    u8 unused_6[2];
    u32 screen_param;
    u16 screen_card;
    u16 screen_step:8; /* these two start at 0 in each state */
    u16 screen_substep:8;
    struct CardPosition screen_from;
    struct CardPosition screen_to;
    u8 info_fixed:1;
    u8 command_menu_step:4;
    enum CardCommand command:4 __attribute__((packed)); /* the card it is for: */
    u16 commands:16 __attribute__((packed));
    u8 command_player:1;
    u16 command_zone:7 __attribute__((packed));
    u32 command_index:8;
    u16 command_location:8 __attribute__((packed));
    u32 details_step:4;
    u16 details_location:8;
    u8 looking_at_field:1; /* while a card list waits */
    u32 list_step:4 __attribute__((packed));
    EffectListSource16 effect_list_source:4;
    u16 later_step:8;
    u16 unused_20_14:2;
    u8 unused_22[2];
    struct CardListEntry chosen[256];
    struct CardChain *chain; /* the one being shown */
    u8 chain_step:4;
    u8 chain_resolving:1; /* the chain banner says "resolving" (ShowChain, InitChainBanner) */
    u8 field_covered:1;
    u16 chain_line_height:7;
    u32 unused_428_13:8;
    u32 unused_428_21:8;
    u16 settings_location:8
        __attribute__((packed)); /* the card whose activation settings are shown, or LOCATION_NONE */
    u32 settings_card:12;
    u32 unused_42C_17:15;
    u32 settings_flags;
    u32 settings_step:4;
    u32 settings_open:1;
    u32 unused_434_5:7;
    u32 unused_434_12:8;
    u32 options_step:4;
    u8 setup_step:4;
    enum SetupPrompt setup_prompt:4;
    u8 starting_player:2;
    u8 results_step:4;
    u16 link_error_step:4;
    u16 unused_438_10:6;
    u8 unused_43A;
    char message[0x201]; /* what a duelist says (ReplaceMonsterOrSpellInTemplate) */
    u16 shown_quotes;    /* a bit per enum QuoteSituation: SayDuelQuote does not say it again */
    /* the location of the card that says it, by enum QuoteSituation; only used for QUOTE_DIRECT_ATTACK */
    u8 quote_cards[15];
    u8 unused_64D[3];
};
ASSERT_SIZE(DuelState, 0x650);

extern struct DuelState DuelState;

/* a screen parameter made of two values */
#define SCREEN_PARAMS(low, high) ((high) << 16 | (low))
#define SCREEN_PARAM_LOW()       ((u16)DuelState.screen_param)
#define SCREEN_PARAM_HIGH()      (DuelState.screen_param >> 16)

/* the parameter of DUEL_SCREEN_COIN_CALL and DUEL_SCREEN_COINS */
#define COIN_PARAM_COINS(count)  ((count) << 14)
#define COIN_PARAM_HEADS(count)  ((count) << 11)
#define COIN_PARAM_CALLED(count) ((count) << 8)
#define COIN_PARAM_RIGHT         1
#define PARAM_COINS(param)       FIELD(param, 14, 2)
#define PARAM_HEADS(param)       FIELD(param, 11, 3)
#define PARAM_CALLED(param)      FIELD(param, 8, 3)

#endif
