#include "global.h"
#include "game/card.h"
#include "structs/CardStats.h"

extern const u16 card_frame_palettes_normal[], card_frame_palettes_effect[], card_frame_palettes_fusion[],
    card_frame_palettes_ritual[], card_frame_palettes_spell[], card_frame_palettes_trap[];

const u16 *GetCardFramePalette(u16 card) {
    s32 stats = card_stats[card];

    switch (CARD_STATS_RACE(stats)) {
        case TYPE_TRAP:
            return card_frame_palettes_trap;
        case TYPE_SPELL:
            return card_frame_palettes_spell;
    }
    switch (CARD_STATS_CATEGORY(stats)) {
        case CATEGORY_EFFECT:
            return card_frame_palettes_effect;
        case CATEGORY_FUSION:
            return card_frame_palettes_fusion;
        case CATEGORY_RITUAL:
            return card_frame_palettes_ritual;
    }
    return card_frame_palettes_normal;
}
