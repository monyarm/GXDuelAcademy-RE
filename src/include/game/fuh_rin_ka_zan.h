#ifndef GAME_FUH_RIN_KA_ZAN_H
#define GAME_FUH_RIN_KA_ZAN_H

/* the four effects of Fuh-Rin-Ka-Zan */
enum FuhRinKaZanEffect
{
    FUH_RIN_KA_ZAN_DESTROY_MONSTERS = 1,
    FUH_RIN_KA_ZAN_DESTROY_SPELLS_TRAPS = 2,
    FUH_RIN_KA_ZAN_DISCARD = 3,
    FUH_RIN_KA_ZAN_DRAW = 4,
};

/* the bit of an effect in a mask of those that can be chosen (FuhRinKaZanEffects) */
#define FUH_RIN_KA_ZAN_BIT(effect) MASK_BIT((effect) - 1)

/* for each mask of four bits: how many are set, and which (from 1) */
extern const struct MaskBitList
{
    u32 count;
    u32 bits[4];
} mask_bit_lists[16];

extern const char *const fuh_rin_ka_zan_texts[];

#endif
