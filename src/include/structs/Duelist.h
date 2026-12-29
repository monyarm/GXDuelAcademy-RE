#ifndef DUELIST_H
#define DUELIST_H

#include "game/duel.h"

#include "structs/DuelCard.h"

/* One duelist (DUELIST_SIZE): Duelist[0] the player, Duelist[1] the opponent; the card-location
   byte is player << 7 | index into cards. */
struct Duelist
{
    s32 life_points;
    s32 timer; /* seconds: left where the duel has a time limit, else played (RunDuelTimer) */
    /* what the duel did to this duelist's life points and monsters, for the results and the practical exam */
    s32 total_damage;
    s32 battle_damage;
    u16 monsters_destroyed;
    u16 monsters_destroyed_in_battle;
    /* what the duelist did, for the practical exam (IsPracticalExamPassed) and the packs the shop sells for it
       (SaveData.player.duel_feats) */
    u16 monster_effects_used:7;
    u16 spells_used:7;
    u16 traps_used:7 __attribute__((packed));
    u16 fusion_summons:7;
    u16 ritual_summons:7 __attribute__((packed));
    u16 special_summons:7;
    u16 used_fusion_spell:1;
    u16 normal_spells_used:3;
    u16 used_field_spell:1;
    u16 used_equip_spell:1;
    u8 used_ritual_spell:1;
    u8 used_continuous_spell:1;
    u8 used_quick_play_spell:1;
    u8 normal_traps_used:3;
    u8 used_continuous_trap:1;
    u8 used_counter_trap:1;
    u8 slots_used:7;
    /* crosses into the next word, as removed_count does; packed for the modern gcc that writes the offsets */
    u32 hand_count:7 __attribute__((packed));
    u16 deck_count:7;
    u16 graveyard_count:7 __attribute__((packed));
    u16 fusion_deck_count:7;
    u32 removed_count:7 __attribute__((packed));
    u8 unused_20_2:6;
    u8 unused_21[3];
    struct DuelCard cards[128];
    u8 hand[0x80];        /* zone 15, card-location bytes */
    u8 deck[0x80];        /* zone 12 */
    u8 graveyard[0x80];   /* zone 13 */
    u8 fusion_deck[0x80]; /* zone 11 */
    u8 removed[0x80];     /* removed from play, zone 14 */
    /* HandleWinCondition */
    u8 cannot_draw:1;
    u8 has_exodia:1;
    u8 has_destiny_board:1;
    u8 cannot_change_position:1;
    /* summons the player may not make this turn and in their next turn, which replaces the first at
       the turn's start (ActionBeginTurn): 7 for Scapegoat and Stray Lambs, 5 for Non Aggression Area */
    SummonLimits16 summon_limits:3;
    u16 next_summon_limits:3 __attribute__((packed));
    u8 normal_summon_used:1;
    u8 has_normal_summoned:1;
    u8 has_special_summoned:1;
    u8 end_battle_phase:1; /* the phase machine then asks to */
    u8 unused_2AA5_6:2;
    u8 skip_turn:1;   /* the next one */
    u32 draw_skips:3; /* Draw Phases to skip, counted down by action 45 */
    u32 skip_standby:1;
    u32 skip_battle:1;
    u8 battle_phase_used:1;   /* this turn: over, or given up for Makiu */
    u8 has_used_spell_trap:1; /* this turn */
    u8 unused_2AA7[1];
    u16 unused_2AA8_0:7;
    u16 listed_location_count:7;
    u16 unused_2AA8_14:2;
    u8 listed_locations[0x40];   /* action 53 adds and removes one */
    u8 blocked_monster_zones:5;  /* a bit per zone (Ground Collapse, Ojama King), set by action 35 */
    u8 crush_card_virus_turns:3; /* cut card 4667 (Crush Card Virus)'s count shown by the status list */
    u8 unused_2AEB_0:1;
    u8 waboku_active:1;
    u8 unused_2AEB_2:3;         /* ActionCardEffect's value for cut card 5063; never read */
    u8 dark_necrofear_active:1; /* set for cut card 5222 (Dark Necrofear) */
    u8 destruction_punch_active:1;
    u8 unused_2AEB_7:1;
    u8 unused_2AEC[2];                 /* ActionCardEffect's 16-bit value for cut card 5312; never read */
    u8 hino_kagu_tsuchi_active:1;      /* with drop_off_active, cleared by action 45 */
    u8 drop_off_active:1;              /* set by action 48 */
    u8 unused_2AEE_2:3;                /* ActionCardEffect's value for cut card 5433; never read */
    u8 hieroglyph_lithograph_active:1; /* cut card 5535 (Hieroglyph Lithograph); hand size limit 7 */
    u8 d_tribe_active:1;               /* D. Tribe */
    /* only cleared by ActionFinishTurn; never set or read */
    u16 unused_2AEE_7:4 __attribute__((packed));
    u8 piercing_damage:1;
    u16 countdown_turns:5 __attribute__((packed)); /* of Final Countdown; the duel is won at 20 */
    u16 countdown_active:1;   /* Final Countdown was played: countdown_turns goes up as each turn ends */
    u16 blue_eyes_attacked:1; /* rules out Burst Stream of Destruction */
    u16 burst_stream_used:1;
    u16 red_eyes_attacked:1; /* rules out Inferno Fire Blast */
    u16 inferno_fire_blast_used:1;
    /* cleared as each turn ends (winged_kuriboh_active only for the duelist whose turn it was) */
    u16 mokey_mokey_smackdown_active:1;
    u16 threatening_roar_active:1;
    u8 deck_devastation_virus_turns:3; /* turns left destroying drawn monsters of 1500 ATK or less */
    u8 winged_kuriboh_active:1;
    u8 kaminote_blow_active:1;
    /* the monsters Fusion Summoned with Power Bond, for its damage at the End Phase (EffectPowerBond);
       the count crosses the halfword: packed for the modern gcc that writes the offsets */
    u32 power_bond_count:4 __attribute__((packed));
    u8 power_bond_monsters[0x15];
};
ASSERT_SIZE(Duelist, 0x2B08);

extern struct Duelist Duelist[2];

static inline u32 GetHandCard(u32 player, s32 i) {
    return Duelist[player].hand[i];
}
/* the same as a u8, which some loops need to match */
static inline u8 GetHandCardU8(u32 player, s32 i) {
    return Duelist[player].hand[i];
}

#endif
