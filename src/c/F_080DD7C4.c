#include "global.h"
#include "structs/CardStats.h"

extern u32 card_frame_palettes_effect;

extern u32 card_frame_palettes_fusion;

extern u32 card_frame_palettes_normal;

extern u32 card_frame_palettes_ritual;

extern u32 card_frame_palettes_spell;

extern u32 card_frame_palettes_trap;

extern s32 card_stats[];

s32 F_080DD7C4(u16 a0) {
    s32 v0;
    long new_var;
    v0 = card_stats[a0];
    switch (((u32)((248 << 17) & v0)) >> 20) {
        case 21:
            return &card_frame_palettes_spell;

        case 22:
            return &card_frame_palettes_trap;

        default:
            new_var = CARD_STATS_CATEGORY(v0);
            switch (new_var) {
                case 1:
                    return &card_frame_palettes_effect;

                case 2:
                    return &card_frame_palettes_fusion;

                case 3:
                    return &card_frame_palettes_ritual;

                default:
                    return &card_frame_palettes_normal;
            }
    }
}
