#ifndef TARGET_SELECT_H
#define TARGET_SELECT_H

#include "structs/DuelProgress.h"

#include "structs/SysState.h"

enum Phase
{
    PHASE_DRAW = 0,
    PHASE_STANDBY = 1,
    PHASE_MAIN_1 = 2,
    PHASE_BATTLE = 3,
    PHASE_MAIN_2 = 4,
    PHASE_END = 5,
    PHASE_BETWEEN_TURNS = 6,
} __attribute__((packed));

/* the entries of battle_phase_steps */
enum BattlePhaseStep
{
    BATTLE_PHASE_BEGIN = 0,
    BATTLE_PHASE_CHOOSE_ATTACKER = 1,
    BATTLE_PHASE_DECLARE_ATTACK = 2,
    BATTLE_PHASE_RESOLVE_DECLARATION = 3,
    BATTLE_PHASE_START_BATTLE = 4,
    BATTLE_PHASE_RUN_BATTLE = 5,
    BATTLE_PHASE_ATTACK_AGAIN = 6,
    BATTLE_PHASE_END_EVENT = 7,
    BATTLE_PHASE_FINISH = 8,
    BATTLE_PHASE_STEP_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));

/* what a player is asked (SetTargetSelectRequest), carried out by ProcessTargetSelectRequest; 6, 13, 14 and 26
   are asked by cut cards and nothing handles them */
enum TargetRequest
{
    REQUEST_DISCARD =
        1, /* arguments: the number | 0xFF00; 1 (unused) | 2 when the opponent makes them discard */
    REQUEST_DISCARD_EXCEPT = 2, /* the same with the location that may not be chosen in the high byte */
    REQUEST_RANDOM_DISCARD = 3,
    REQUEST_DELINQUENT_DUO_DISCARD = 4,
    REQUEST_RANDOM_BANISH = 5,
    REQUEST_TRIBUTE = 8, /* arguments: the monster it is for | states << 8, the card it is for */
    REQUEST_LEVEL = 9,   /* only a cut card asks it, and it is answered at once */
    REQUEST_CARD_TYPE = 10,
    REQUEST_TYPE = 11,
    REQUEST_ATTRIBUTE = 12,
    REQUEST_PAINFUL_CHOICE = 15,
    REQUEST_MONSTER_TO_SUMMON = 17, /* arguments: the card that summons it, its location */
    REQUEST_EFFECT_ORDER = 18,      /* arguments: a list of locations behind its length */
    REQUEST_ATTACK_AGAIN = 19,      /* argument: the monster | 1 << 8 for an effect that asks otherwise */
    REQUEST_SPELL_COUNTERS = 20,    /* argument: how many to remove */
    REQUEST_COIN_CALL = 21,
    REQUEST_THREE_COINS = 22,
    REQUEST_SHOW_CARD = 23,
    REQUEST_MAGIC_ARM_SHIELD_TARGET = 24,
    REQUEST_GILASAURUS = 29,
};
typedef enum TargetRequest TargetRequest16 __attribute__((mode(HI)));

struct TargetSelect
{
    u8 field[2][11]; /* per player: 5 monster, 5 spell/trap, 1 field zone; card-location bytes */
    u8 unused_16[2];
    u8 stats_refresh_pending:1;
    u8 unused_18_1:1; /* always set and cleared with stats_refresh_pending; never read */
    u8 unused_18_2:4;
    u8 duel_over:1;
    u8 unused_18_7:1;
    u8 unused_19[3];
    u16 turn;                /* the screen shows one more */
    u8 duel_music_enabled:1; /* whether a duel plays its music */
    u8 turn_player:1;
    enum Phase phase:3;
    u8 link_phase_paused:1; /* 0xF006 pauses the linked duel's phase steps, 0xF007 resumes */
    u8 unused_1E_6:2;
    u8 unused_1F_0:5;
    enum DuelResult duel_result:3;
    u8 link_lost:1;
    u8 setup_done:1;
    u8 unused_20_2:1;
    u32 unused_20_3:8;
    u16 puzzle_retries:4; /* made so far, at most 10 */
    enum BattlePhaseStep phase_step:8 __attribute__((packed));
    u16 phase_substep:8 __attribute__((packed));
    u16 unused_20_31:1;
    u32 unused_24_0:15;
    u16 phase_state:8 __attribute__((packed)); /* where the running duel_phase_steps entry is */
    u16 phase_frames:8 __attribute__((packed));
    u16 upkeep_step:8 __attribute__((packed)); /* state of the card upkeep cost, RunUpkeepCost */
    u16 unused_28_7:8;
    u32 unused_28_15:8;
    u16 unused_28_23:8 __attribute__((packed));
    u8 skip_main_phase_2:1; /* End Turn was chosen at the Battle Phase prompt: skip Main Phase 2 */
    u8 action_queue_step;   /* state of the queued actions: 0 takes the next, 1 runs it, 2 finishes it */
    u8 unused_2D[3];
    u32 unused_30_0:8;
    u8 linked:1; /* the player with the other GBA is asked: answer comes over the link */
    u8 asking:1; /* until the answer has come */
    /* asked of the player (SetTargetSelectRequest, FlushTargetSelectRequest) */
    u8 request_player:1;
    u8 unused_30_11:1;
    TargetRequest16 request:6 __attribute__((packed));
    u32 unused_30_18:14;
    u16 request_args[8]; /* or a list behind its length (RequestTargetSelectList) */
    u8 action_step;      /* where the action being carried out is */
    u8 unused_45;
    u16 answers[8];     /* a location, yes or no, ... by request */
    u16 picked_place;   /* where the cursor was; PickFieldLocation only sets it where it found no card */
    u8 picked_location; /* card-location byte PickFieldLocation put here, LOCATION_NONE for none */
    u8 command_running:1;
    u16 command_step:8 __attribute__((packed));
    /* what the player gives for a Special Summon from the hand */
    u8 summon_cost_step:4;
    u16 summon_cost_paid:4 __attribute__((packed)); /* how many cards so far */
    u8 unused_5B_1:7;
    u16 summon_cost_cards; /* the first two locations */
    u8 unused_5E[6];
};
ASSERT_SIZE(TargetSelect, 0x64);

extern struct TargetSelect TargetSelect;

#endif
