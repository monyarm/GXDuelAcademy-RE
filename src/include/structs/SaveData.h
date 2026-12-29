#ifndef SAVE_DATA_H
#define SAVE_DATA_H

#include "event_ids.h"
#include "card_ids.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "packs.h"
#include "rooms.h"

enum Dorm
{
    DORM_SLIFER = 0,
    DORM_RA = 1,
    DORM_OBELISK = 2,
} __attribute__((packed));
typedef enum Dorm Dorm32 __attribute__((mode(SI)));

/* saved-data layout counts */
#define DAYS_COUNT          384
#define EXAM_QUESTION_COUNT 201
#define TIMED_DUEL_COUNT    100
#define PUZZLE_COUNT        68
#define FLAG_WORD_COUNT     ((FLAG_COUNT + 15) / 16)
#define PERIOD_NONE         PERIOD_CURRENT_PERIOD /* SaveDay.period: no period */
#define PLAYER_NAME_LENGTH  32

/* deck size limits */
#define DECK_MIN_CARDS      40
#define DECK_MAX_CARDS      99
#define SIDE_DECK_MAX_CARDS 15
#define PACK_STOCK_MAX      99

/* the player's, best first; the titles are in rank_titles */
enum Rank
{
    RANK_KING_OF_GAMES = 1,
    RANK_PRINCE_OF_GAMES,
    RANK_CELEBRITY_DUELIST,
    RANK_ELITE_DUELIST,
    RANK_HONORED_DUELIST,
    RANK_SHREWD_DUELIST,
    RANK_SUPERIOR_DUELIST,
    RANK_CALM_DUELIST,
    RANK_FIERY_DUELIST,
    RANK_AVERAGE_DUELIST,
    RANK_NOVICE_DUELIST,
    RANK_APPRENTICE_DUELIST,
    RANK_DROPOUT_BOY,
} __attribute__((packed));
typedef enum Rank Rank16 __attribute__((mode(HI)));
typedef enum Rank Rank32 __attribute__((mode(SI)));
#define RANK_AT_LEAST(rank, lowest) ((rank) <= (u32)(lowest))
#define RANK_BELOW(rank, limit)     ((rank) > (u32)(limit))

/* the numbers GetDuelStatByType gives of the duels against a character */
enum DuelStat
{
    DUEL_STAT_UNUSED_A = 0, /* result 0, which CountDuelResult is never given: always 0 */
    DUEL_STAT_WINS = 1,
    DUEL_STAT_LOSSES = 2,
    DUEL_STAT_DRAWS = 3,
    DUEL_STAT_DUELS = 6, /* all of them */
};

/* A character's record (characters.json index). */
struct SaveCharacter
{
    u8 present:1; /* can be met by now; the met and unmet events change it together with met */
    u8 mail_unlocked:1;
    u8 met:1;
    enum Room room:6 __attribute__((packed)); /* where they are, 0 for nowhere */
    u8 unused_1_1:7;
    u16 unused_2:16; /* 0xFFFF in a new game; never read */
    u16 wins;
    u16 losses;
    u16 ties;
    u16 unused_A; /* DUEL_STAT_UNUSED_A: never changed in a real duel */
};

/* A card's record (card number - 1). Card 1's first two bytes double as the game options
   (SAVE_OPTIONS below): the first two bytes there hold the option bits. */
struct SaveCard
{
    u8 language:3;
    u8 animation_speed:2;
    u8 confirm_activation:1;
    u8 simple_battle:1;
    u8 show_cut_ins:1;
    u8 japanese_names:1;
    u8 deck_in_use:5;
    u8 field_layout:2;
    u8 unused_2[2];
    u16 unused_4_0:1;
    u8 obtained:1;
    u16 password_used:1; /* bought at the password machine */
    u16 count:8;
    u16 unused_4_11:5;
    u8 unused_6[2];
    u32 effect_flags; /* its activation settings; set with the first copy */
};

/* A counter (enum Counter) of the add_counter and set_counter events. */
struct SaveCounter
{
    u16 running:1; /* until it is 0, unless keep is set */
    u16 daily:1;   /* counts down by the day */
    u16 keep:1;
    u16 count:13;
    u16 unused_2;
};

struct SaveDeck
{
    char name[32];
    u8 main_count:7; /* of the cards in SaveData.main_decks, .. */
    u16 side_count:4 __attribute__((packed));
    u16 fusion_count:7 __attribute__((packed));
    u32 unused_20_18:14;
};

struct SavePack
{
    u8 unused_0_0:1;
    u8 stock:7; /* packs the shop has left, at most 99 */
    u8 unused_1[3];
};

struct SaveRoom
{
    u8 open:1;      /* can be entered (the Ra dorm once Bastion can be met) */
    u8 closed:1;    /* for now, as at night */
    u8 character:6; /* who is there */
    u8 unused_1[1];
    Event16 event; /* of talking to them */
};

struct SaveTimedDuel
{
    u8 open:1; /* its tier is within reach (OpenTimedDuelsInReach) */
    u8 won:1;  /* a tier opens when 70% of the one before are (GetHighestOpenTimedDuelTier) */
    u8 played:1;
    u8 unused_0_3:5;
    u8 unused_1[3];
};

/* a question of the written exam (exam.json) */
struct SaveExamQuestion
{
    u8 asked:1;
    u8 right:1;  /* was answered right once */
    u8 picked:1; /* for the exam in progress */
    u8 unused_0_3:5;
    u8 unused_1[3];
};

/* Something that happened on a day. */
/* SaveData.day_count */
#define DAY_COUNT_MASK 0x7FFF
#define DAYS_UNSORTED  0x8000 /* a day was added since SortSaveDays */

struct SaveDay
{
    u16 day;
    Period16 period:2; /* PERIOD_CURRENT_PERIOD for none */
    Character16 character:5;
    enum Room room:5; /* one of the first 32, 0: where the player is */
    u16 busy:3;       /* BUSY_*; 0: only a note, the time is free for an appointment */
    u16 done:1;
    u16 kind:4; /* 3: with the character's name (FormatDayRecord) */
    u16 unused_4_4:12;
    u16 hidden:1; /* the calendar does not show it */
    u16 event:15;
};

/* what the player has done in duels against characters (RunCharacterDuel): SaveData.player.duel_feats */
enum DuelFeat
{
    DUEL_FEAT_MONSTER_EFFECTS = MASK_BIT(0), /* five, over all duels */
    DUEL_FEAT_FIELD_SPELL = MASK_BIT(1),
    DUEL_FEAT_EQUIP_SPELL = MASK_BIT(2),
    DUEL_FEAT_FUSION_SPELL = MASK_BIT(3),
    DUEL_FEAT_RITUAL_SPELL = MASK_BIT(4),
    DUEL_FEAT_CONTINUOUS_SPELL = MASK_BIT(5),
    DUEL_FEAT_CONTINUOUS_TRAP = MASK_BIT(6),
    DUEL_FEAT_NORMAL_SPELLS = MASK_BIT(7), /* five */
    DUEL_FEAT_QUICK_PLAY_SPELL = MASK_BIT(8),
    DUEL_FEAT_NORMAL_TRAPS = MASK_BIT(9), /* five */
    DUEL_FEAT_COUNTER_TRAP = MASK_BIT(10),
};

struct SavePlayer
{
    char name[PLAYER_NAME_LENGTH];
    enum Dorm dorm:2;
    enum Rank rank:4;
    /* counted up to 5 over the duels against characters, then the feat is set */
    u16 monster_effects_used:3 __attribute__((packed));
    u16 normal_spells_used:3;
    u16 normal_traps_used:3;
    u16 duel_feats:11 __attribute__((packed)); /* DUEL_FEAT_*: what the shop sells the packs of kind 1 for */
    u8 unused_4CEB_2:6;
};

/* The save data, at the EWRAM base: AgbMain reads it from SRAM at boot, the game plays in
   it, WriteSaveData writes it back whole. head_checksum covers +0..+0x3856 (with the
   signature, IsSaveHeadValid), checksum the whole block before it (IsSaveChecksumValid). */
struct SaveData
{
    struct SaveCard cards[CARD_COUNT]; /* by card number - 1 */
    u8 unused_3840[4];
    u32 today;
    u32 duel_points;
    enum Room room:12;
    enum Period period:2;
    u8 banlist:2;    /* the one in use (BanlistEntry.copies) */
    u8 signature[8]; /* "YUGIOHGX" (WriteSaveSignature) */
    u16 head_checksum;
    /* the cards of the saved decks (card numbers); main and fusion deck hold 99 together (AddCardToMainDeck) */
    u16 main_decks[8][DECK_MAX_CARDS];
    u16 side_decks[8][DECK_MAX_CARDS];
    u16 fusion_decks[8][DECK_MAX_CARDS];
    struct SaveDeck decks[8]; /* the rows of the deck list */
    struct SavePack packs[PACK_COUNT];
    struct SavePlayer player;
    struct SaveCharacter characters[CHARACTER_COUNT];
    struct SaveRoom rooms[ROOM_COUNT]; /* by enum Room; the first is not used */
    struct SaveDay days[DAYS_COUNT];   /* the latest first, from 1 on */
    u16 day_count;                     /* how many of days are used; see DAY_COUNT_MASK */
    u16 exam_topic;
    u16 flags[FLAG_WORD_COUNT]; /* the event flags, one bit each (flags.jsonc) */
    struct SaveExamQuestion exam_questions[EXAM_QUESTION_COUNT]; /* the first is not used */
    struct SaveTimedDuel timed_duels[TIMED_DUEL_COUNT];          /* by deck pool entry (RunTimedDuelSelect) */
    struct SaveTimedDuel puzzles[PUZZLE_COUNT];
    struct SaveCounter counters[COUNTER_COUNT]; /* enum Counter */
    u16 checksum;
    u8 unused_6186[2];
};

extern struct SaveData SaveData;

STATIC_ASSERT(ARRAY_SIZE(SaveData.days) == DAYS_COUNT, days_count_mismatch);
STATIC_ASSERT(ARRAY_SIZE(SaveData.flags) == FLAG_WORD_COUNT, flag_word_count_mismatch);
STATIC_ASSERT(ARRAY_SIZE(SaveData.exam_questions) == EXAM_QUESTION_COUNT, exam_question_count_mismatch);
STATIC_ASSERT(ARRAY_SIZE(SaveData.timed_duels) == TIMED_DUEL_COUNT, timed_duel_count_mismatch);
STATIC_ASSERT(ARRAY_SIZE(SaveData.puzzles) == PUZZLE_COUNT, puzzle_count_mismatch);

/* The options live in card 1's record (bytes +0 and +1 of the save data); old_agbcc has no
   anonymous unions, so they are reached through these. */
#define DUEL_POINTS_MAX 99999999

#define SAVE_OPTIONS         (SaveData.cards[0])
#define SAVE_LANGUAGE        (SAVE_OPTIONS.language)        /* 0 Japanese, 1 English (SetLanguage) */
#define SAVE_ANIMATION_SPEED (SAVE_OPTIONS.animation_speed) /* 0..3; the fades take it + 1 */
#define SAVE_CONFIRM_ACTIVATION \
    (SAVE_OPTIONS.confirm_activation) /* ask before activating Quick-Play Spells and Traps */
#define SAVE_SIMPLE_BATTLE  (SAVE_OPTIONS.simple_battle)
#define SAVE_SHOW_CUT_INS   (SAVE_OPTIONS.show_cut_ins) /* the duelists' cut-ins in a duel (RunCutInScreen) */
#define SAVE_JAPANESE_NAMES (SAVE_OPTIONS.japanese_names) /* on a Japanese ROM, the card names in Japanese */
#define SAVE_DECK           (SAVE_OPTIONS.deck_in_use) /* the deck in use (the highlighted row of the deck list) */

#endif
