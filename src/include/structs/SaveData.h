#ifndef SAVE_DATA_H
#define SAVE_DATA_H

/* A character's record (characters.json index). */
struct SaveCharacter
{
    u8 unk_0_0:1; /* set and cleared together with met by the met / unmet events */
    u8 unk_0_1:1;
    u8 met:1;
    u8 unk_0_3:5;
    u8 unk_1[0xB];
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
    u8 unk_0_0:3;
    u8 unk_0_3:2;            /* an option, 0..3, passed + 1 to the fade functions (animation speed?) */
    u8 confirm_activation:1; /* ask before activating Quick-Play Spells and Traps (F_080B0948) */
    u8 unk_0_6:1;            /* an option (F_080908CC, F_08091D8C) */
    u8 unk_0_7:1;
    u8 unk_1;
    u8 unk_2[0x2];
    u16 unk_4_0:3;
    u16 unk_4_3:13;
    u8 unk_6[0x383E];
    u32 week_day;
    u32 duel_points;
    u16 room:12;  /* enum Room */
    u16 period:2; /* enum Period */
    u16 unk_384C_14:2;
    u8 signature[0x8]; /* "YUGIOHGX" (WriteSaveSignature) */
    u16 head_checksum;
    u8 unk_3858[0x13B0];
    u8 unk_4C08;
    u8 unk_4C09[0xDF];
    u8 dorm:2;
    u8 rank:4;
    u8 unk_4CE8_6:2;
    u8 unk_4CE9[0x3];
    struct SaveCharacter characters[36];
    u8 unk_4E9C[0xC68];
    u16 unk_5B04;
    u16 unk_5B06;
    u16 flags[12]; /* the event flags, one bit each (flags.jsonc) */
    u8 unk_5B20[0x5C4];
    struct SaveCardCount card_counts[40];
    u16 checksum;
    u8 unk_6186[0x2];
};

extern struct SaveData SaveData;

#endif
