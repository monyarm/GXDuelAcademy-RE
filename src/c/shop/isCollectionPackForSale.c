#include "global.h"
#include "packs.h"
#include "structs/SaveData.h"

/* 1 once a pack of a kind of effect is for sale: at rank 8, for a solved puzzle or for having used such cards */
s32 IsCollectionPackForSale(u16 pack) {
    if (SaveData.player.rank <= 7u) return 1;
    switch (pack) {
        case PACK_EFFECT_MONSTERS:
            if (SaveData.puzzles[1].won || DUEL_FEAT_MONSTER_EFFECTS & SaveData.player.duel_feats) return 1;
            break;
        case PACK_VARIOUS_FIELDS:
            if (SaveData.puzzles[44].won || DUEL_FEAT_FIELD_SPELL & SaveData.player.duel_feats) return 1;
            break;
        case PACK_EQUIPMENTS:
            if (SaveData.puzzles[40].won || DUEL_FEAT_EQUIP_SPELL & SaveData.player.duel_feats) return 1;
            break;
        case PACK_FUSIONS:
            if (SaveData.puzzles[3].won || DUEL_FEAT_FUSION_SPELL & SaveData.player.duel_feats) return 1;
            break;
        case PACK_RITUALS:
            if (SaveData.puzzles[2].won || DUEL_FEAT_RITUAL_SPELL & SaveData.player.duel_feats) return 1;
            break;
        case PACK_CONTINUOUS_EFFECTS:
            if ((SaveData.puzzles[41].won && SaveData.puzzles[48].won) ||
                (DUEL_FEAT_CONTINUOUS_SPELL & SaveData.player.duel_feats &&
                 DUEL_FEAT_CONTINUOUS_TRAP & SaveData.player.duel_feats))
                return 1;
            break;
        case PACK_SPELL_COLLECTION_1:
            if (SaveData.puzzles[4].won || DUEL_FEAT_NORMAL_SPELLS & SaveData.player.duel_feats) return 1;
            break;
        case PACK_SPELL_COLLECTION_2:
            if (SaveData.puzzles[4].won || DUEL_FEAT_QUICK_PLAY_SPELL & SaveData.player.duel_feats) return 1;
            break;
        case PACK_TRAP_COLLECTION_1:
            if (SaveData.puzzles[5].won || DUEL_FEAT_NORMAL_TRAPS & SaveData.player.duel_feats) return 1;
            break;
        case PACK_TRAP_COLLECTION_2:
            if (SaveData.puzzles[5].won || DUEL_FEAT_COUNTER_TRAP & SaveData.player.duel_feats) return 1;
            break;
    }
    return 0;
}
