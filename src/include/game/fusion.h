#ifndef GAME_FUSION_H
#define GAME_FUSION_H

#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/FusionRecord.h"

s32 CountEmptyFieldSlots(u32 player);
s32 FusionRecordIndex(s32 card);
s32 MatchFusionMaterial(u32 at, u32 monster, u32 found);

/* Lists the cards that can be materials of the Fusion Monster at `monster`: the ones in the player's Monster Card Zones
   and in a pile, `hand` or `graveyard`. Returns their number, or 0 if they are not enough.
   The two files declare CheckFusionMaterials with different results. */
#define DEFINE_LIST_FUSION_MATERIALS(name, pile)                                 \
    s32 name(s32 player, u8 monster, u8 *list) {                                 \
        s32 found = 0;                                                           \
        s32 count = 0;                                                           \
        s32 i;                                                                   \
                                                                                 \
        FusionRecordIndex(monster);                                              \
        CountEmptyFieldSlots(player);                                            \
        for (i = 0; i < 5; i++) {                                                \
            u8 location = DUEL_FIELD->select.field[player][i];                   \
                                                                                 \
            if (location != LOCATION_NONE) {                                     \
                s32 material = MatchFusionMaterial(location, monster, found);    \
                                                                                 \
                if (material > 0) {                                              \
                    list[count++] = location;                                    \
                    found |= material;                                           \
                }                                                                \
            }                                                                    \
        }                                                                        \
        for (i = 0; i < Duelist[player].pile##_count; i++) {                     \
            u8 location = Duelist[player].pile[i];                               \
            s32 material = MatchFusionMaterial(location, monster, found);        \
                                                                                 \
            if (material > 0) {                                                  \
                list[count++] = location;                                        \
                found |= material;                                               \
            }                                                                    \
        }                                                                        \
        if (CheckFusionMaterials(player, monster, list, count, 0)) return count; \
        return 0;                                                                \
    }

/* whether the player chose exactly the materials of the monster */
#define DEFINE_ARE_FUSION_MATERIALS(name)                             \
    s32 CheckFusionMaterials(s32, s32, u8 *, s32, s32);               \
                                                                      \
    u16 name(u8 monster, u8 *materials, s32 count) {                  \
        return CheckFusionMaterials(0, monster, materials, count, 1); \
    }

#endif
