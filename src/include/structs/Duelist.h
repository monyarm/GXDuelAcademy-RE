#ifndef DUELIST_H
#define DUELIST_H

#include "structs/DuelCard.h"

/* One duelist (DUELIST_SIZE): Duelist[0] the player, Duelist[1] the opponent; the card-location
   byte is player << 7 | index into cards.
   Fields unk_<offset>[_<bit>] until named. */
struct Duelist
{
    s32 life_points;
    s32 unk_4;
    s32 unk_8; /* _F_08005BFC: opponent unk_8 - unk_C and unk_C compared with 7999 */
    s32 unk_C;
    u8 unk_10[2];
    u16 unk_12;
    u32 unk_14_0:7;
    u32 unk_14_7:7;
    u32 unk_14_14:7;
    u32 power_bond_uses:7; /* counted up to 127 by EffectPowerBond */
    u32 unk_14_28:7 __attribute__((packed));
    u16 unk_18_3:7; /* counter <= 127 (_F_0806CE2C) */
    u16 unk_18_10:6;
    u8 unk_1A_0:1;
    u8 unk_1A_1:1;
    u8 unk_1A_2:1;
    u8 unk_1A_3:3;
    u8 unk_1A_6:1;
    u8 unk_1A_7:1;
    u8 slots_used:7; /* entries of cards in use (_F_08072994 inserts, _F_0800557C clears) */
    /* crosses into the next word, as removed_count does; packed for the modern gcc that writes the offsets */
    u32 hand_count:7 __attribute__((packed));
    u32 deck_count:7;
    u32 graveyard_count:7;
    u32 fusion_deck_count:7;
    u32 removed_count:7 __attribute__((packed));
    u8 unk_20_2:6;
    u8 unk_21[3];
    struct DuelCard cards[128];
    u8 hand[0x80];        /* zone 15, card-location bytes */
    u8 deck[0x80];        /* zone 12 */
    u8 graveyard[0x80];   /* zone 13 */
    u8 fusion_deck[0x80]; /* zone 11 */
    u8 removed[0x80];     /* removed from play, zone 14 */
    u8 unk_2AA4_0:3;
    u8 unk_2AA4_3:1; /* set by action 50 */
    /* summons the player may not make this turn and in their next turn, which replaces the first at
       the turn's start (_F_0801D4F4): 7 for Scapegoat and Stray Lambs, 5 for Non Aggression Area */
    u16 summon_limits:3;
    u16 next_summon_limits:3 __attribute__((packed));
    u8 unk_2AA5_2:1;
    u8 has_normal_summoned:1;  /* this turn */
    u8 has_special_summoned:1; /* this turn */
    u8 unk_2AA5_5:1; /* set from action 49's parameter; the phase machine then asks to end the Battle Phase */
    u8 unk_2AA5_6:2;
    u8 unk_2AA6_0:1;  /* set by action 44 */
    u32 draw_skips:3; /* Draw Phases to skip, counted down by action 45 */
    u32 skip_standby:1;
    u32 skip_battle:1;
    u8 unk_2AA6_6:1;
    u8 unk_2AA6_7:1;
    u8 unk_2AA7[1];
    u16 unk_2AA8_0:7;
    u16 unk_2AA8_7:7; /* entries of unk_2AAA */
    u16 unk_2AA8_14:2;
    u8 unk_2AAA[0x40];          /* a list of card-location bytes; action 53 adds and removes one */
    u8 blocked_monster_zones:5; /* a bit per zone (Ground Collapse, Ojama King), set by action 35 */
    u8 unk_2AEA_5:3;
    u8 unk_2AEB_0:1;
    u8 unk_2AEB_1:1;
    u8 unk_2AEB_2:6;
    u8 unk_2AEC[2];
    u8 unk_2AEE_0:1; /* these two are cleared by action 45 */
    u8 unk_2AEE_1:1; /* set by action 48 */
    u8 unk_2AEE_2:4;
    u8 unk_2AEE_6:1;
    u8 unk_2AEE_7:1;
    u8 unk_2AEF_0:3;
    u8 unk_2AEF_3:1;
    u8 unk_2AEF_4:4;
    u16 unk_2AF0_0:2;
    u16 unk_2AF0_2:1; /* set: Burst Stream of Destruction may not activate */
    u16 unk_2AF0_3:1;
    u16 unk_2AF0_4:1; /* set: Inferno Fire Blast may not activate */
    u16 unk_2AF0_5:1;
    u16 unk_2AF0_6:7;
    /* the monsters Fusion Summoned with Power Bond, for its damage at the End Phase (EffectPowerBond);
       the count crosses the halfword: packed for the modern gcc that writes the offsets */
    u32 power_bond_count:4 __attribute__((packed));
    u8 power_bond_monsters[0x15];
}; /* size 0x2B08 */

extern struct Duelist Duelist[2];

#endif
