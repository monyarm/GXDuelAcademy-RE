#ifndef SAVE_DATA_H
#define SAVE_DATA_H

#include "rooms.h"

enum Dorm
{
    DORM_SLIFER = 0,
    DORM_RA = 1,
    DORM_OBELISK = 2,
} __attribute__((packed));

/* A character's record (characters.json index). */
struct SaveCharacter
{
    u8 unk_0_0:1; /* set and cleared together with met by the met / unmet events */
    u8 unk_0_1:1;
    u8 met:1;
    u8 unk_0_3:5;
    u8 unk_1[3];
    u16 wins; /* of the player's duels against the character */
    u16 losses;
    u16 ties;
    u16 unk_A;
};

/* A card's record (card number - 1). Card 1's first two bytes double as the game options
   (SAVE_OPTIONS below): the first two bytes there hold the option bits. */
struct SaveCard
{
    u8 language:3;
    u8 unk_0_3:2;
    u8 unk_0_5:1;
    u8 unk_0_6:1;
    u8 unk_0_7:1;
    u8 unk_1_0:1;
    u8 unk_1_1:5;
    u8 unk_1_6:2;
    u8 unk_2[2];
    u16 unk_4_0:1;
    u8 unk_4_1:1; /* set with the first copy (AddCopiesToTrunk) */
    u16 unk_4_2:1;
    u16 count:8; /* copies owned (GetCardCollectionCount) */
    u16 unk_4_11:5;
    u8 unk_6[2];
    u32 unk_8; /* set with the first copy */
};

/* A counter of the table the give_card / card_mark? events and F_080E6C4C / F_080E6CAC use
   (ids clamped to 40). */
struct SaveCardCount
{
    u16 unk_0_0:1; /* cleared when the last one is taken away, unless unk_0_2 is set (F_080E6C4C) */
    u16 unk_0_1:1;
    u16 unk_0_2:1;
    u16 count:13;
    u16 unk_2;
};

/* A saved deck. */
struct SaveDeck
{
    char name[32];
    u8 main_count:7; /* of the cards in SaveData.main_decks, .. */
    u16 side_count:4 __attribute__((packed));
    u16 fusion_count:7 __attribute__((packed));
    u32 unk_20_18:14;
};

/* A booster pack's record. */
struct SavePack
{
    u8 unk_0_0:1;
    u8 unk_0_1:7;
    u8 unk_1[3];
};

struct SaveUnk4E9C
{
    u8 unk_0_0:1;
    u8 unk_0_1:1;
    u8 unk_0_2:6;
    u8 unk_1[3];
};

/* A timed duel. */
struct SaveTimedDuel
{
    u8 open:1; /* its tier is within reach (F_080C8A2C) */
    u8 won:1;  /* a tier opens when 70% of the one before are (F_080E6B7C) */
    u8 unk_0_2:6;
    u8 unk_1[3];
};

/* Something that happened on a day. */
struct SaveDay
{
    u16 day;
    u8 period:2; /* enum Period; 3 for none */
    u8 character:5;
    u16 unk_2_7:5 __attribute__((packed));
    u8 unk_3_4:3;
    u8 unk_3_7:1;
    u8 kind:4; /* 3: with the character's name (F_080BE89C) */
    u16 unk_4_4:12;
    u16 unk_6_0:1;
    u16 unk_6_1:15;
};

/* The save data, at the EWRAM base: F_080E1B9C reads it from SRAM at boot, the game plays in
   it, WriteSaveData writes it back whole. head_checksum covers +0..+0x3856 (with the
   signature, IsSaveHeadValid), checksum the whole block before it (IsSaveChecksumValid).
   Fields unk_<offset>[_<bit>] until named. */
struct SaveData
{
    struct SaveCard cards[1200]; /* by card number - 1 */
    u8 unk_3840[4];
    u32 week_day;
    u32 duel_points;
    enum Room room:12;
    enum Period period:2;
    u16 unk_384C_14:2;
    u8 signature[8]; /* "YUGIOHGX" (WriteSaveSignature) */
    u16 head_checksum;
    /* the cards of the saved decks (card numbers); main and fusion deck hold 99 together (AddCardToMainDeck) */
    u16 main_decks[8][99];
    u16 side_decks[8][99];
    u16 fusion_decks[8][99];
    struct SaveDeck decks[8];  /* the rows of the deck list */
    struct SavePack packs[56]; /* by enum Pack */
    enum Dorm dorm:2;
    u8 rank:4;
    u8 unk_4CE8_6:2;
    u8 unk_4CE9[3];
    struct SaveCharacter characters[36];
    struct SaveUnk4E9C unk_4E9C[26]; /* the first is not used */
    struct SaveDay days[384];        /* by day of the year, 1 to 383 (F_080E6328) */
    u16 unk_5B04;
    u16 unk_5B06;
    u16 flags[12]; /* the event flags, one bit each (flags.jsonc) */
    u8 unk_5B20[0x324];
    struct SaveTimedDuel timed_duels[100]; /* by deck pool entry (RunTimedDuelSelect) */
    struct SaveTimedDuel unk_5FD4[50];
    u8 unk_609C[0x48];
    struct SaveCardCount card_counts[40];
    u16 checksum;
    u8 unk_6186[2];
};

extern struct SaveData SaveData;

/* The options live in card 1's record (bytes +0 and +1 of the save data); old_agbcc has no
   anonymous unions, so they are reached through these. */
#define DUEL_POINTS_MAX 99999999

#define SAVE_OPTIONS            (SaveData.cards[0])
#define SAVE_LANGUAGE           (SAVE_OPTIONS.language) /* 0 Japanese, 1 English (SetLanguage) */
#define SAVE_ANIMATION_SPEED    (SAVE_OPTIONS.unk_0_3)  /* 0..3; the fades take it + 1 */
#define SAVE_CONFIRM_ACTIVATION (SAVE_OPTIONS.unk_0_5) /* ask before activating Quick-Play Spells and Traps */
#define SAVE_OPTION_0_6         (SAVE_OPTIONS.unk_0_6)
#define SAVE_SHOW_CUT_INS       (SAVE_OPTIONS.unk_0_7) /* the duelists' cut-ins in a duel (RunCutInScreen) */
#define SAVE_JAPANESE_NAMES     (SAVE_OPTIONS.unk_1_0) /* on a Japanese ROM, the card names in Japanese */
#define SAVE_DECK               (SAVE_OPTIONS.unk_1_1) /* the deck in use (the highlighted row of the deck list) */

#endif
