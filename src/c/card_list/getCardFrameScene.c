#include "global.h"
#include "game/card.h"
#include "structs/CardStats.h"

extern const u8 scene_card_info_monster_card_frame[];
extern const u8 scene_card_info_spell_trap_card_frame[];

const u8 *GetCardFrameScene(u16 card) {
    s32 stats = card_stats[card];

    switch (CARD_STATS_RACE(stats)) {
        case TYPE_TRAP:
            return scene_card_info_spell_trap_card_frame;
        case TYPE_SPELL:
            return scene_card_info_spell_trap_card_frame;
    }
    switch (CARD_STATS_CATEGORY(stats)) {
        case CATEGORY_EFFECT:
            return scene_card_info_monster_card_frame;
        case CATEGORY_FUSION:
            return scene_card_info_monster_card_frame;
        case CATEGORY_RITUAL:
            return scene_card_info_monster_card_frame;
    }
    return scene_card_info_monster_card_frame;
}
