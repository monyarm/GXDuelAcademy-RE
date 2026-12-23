#ifndef SAVE_DATA_H
#define SAVE_DATA_H

#include "rooms.h"

/* A character's record (characters.json index). */
struct SaveCharacter
{
    u8 unk_0_0:1; /* set and cleared together with met by the met / unmet events */
    u8 unk_0_1:1;
    u8 met:1;
    u8 unk_0_3:5;
    u8 unk_1[0xB];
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
    u16 unk_4_0:3;
    u16 count:13; /* copies owned (GetCardCollectionCount) */
    u8 unk_6[6];
};

/* A counter of the table the give_card / card_mark? events and F_080E6C4C / F_080E6CAC use
   (ids clamped to 40). */
struct SaveCardCount
{
    u16 unk_0_0:3;
    u16 count:13;
    u16 unk_2;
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
    u8 unk_3858[0x13B0];
    u8 unk_4C08;
    u8 unk_4C09[0xDF];
    u8 dorm:2;
    u8 rank:4;
    u8 unk_4CE8_6:2;
    u8 unk_4CE9[3];
    struct SaveCharacter characters[36];
    u8 unk_4E9C[0xC68];
    u16 unk_5B04;
    u16 unk_5B06;
    u16 flags[12]; /* the event flags, one bit each (flags.jsonc) */
    u8 unk_5B20[0x5C4];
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
#define SAVE_OPTION_0_3         (SAVE_OPTIONS.unk_0_3) /* 0..3, passed + 1 to the fade functions (animation speed?) */
#define SAVE_CONFIRM_ACTIVATION (SAVE_OPTIONS.unk_0_5) /* ask before activating Quick-Play Spells and Traps */
#define SAVE_OPTION_0_6         (SAVE_OPTIONS.unk_0_6)
#define SAVE_SHOW_CUT_INS       (SAVE_OPTIONS.unk_0_7) /* the duelists' cut-ins in a duel (RunCutInScreen) */
#define SAVE_JAPANESE_NAMES     (SAVE_OPTIONS.unk_1_0) /* on a Japanese ROM, the card names in Japanese */
#define SAVE_DECK               (SAVE_OPTIONS.unk_1_1) /* the deck in use (the highlighted row of the deck list) */

#endif
