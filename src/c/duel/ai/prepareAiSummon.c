#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

s32 FindFreeMonsterZone(u32 player, u32 skip);
s32 FindWeakestTributeForAi(s32 limit, u32 tribute_for, u32 source, s32 except);
s32 CanActivateOutsideChain(u32 player, u32 location);
s32 PrepareAiRitualSummon(u32 monster, struct AiSummon *summon, s32 ritual);
s32 FindFusionMaterials(u32 monster, struct AiSummon *summon, s32 spell);
u16 PrepareAiBanishSummon(u32 candidate, struct AiSummon *summon);
u16 FindGateGuardianMaterials(u32 candidate, struct AiSummon *summon);
u16 FindValkyrionMaterials(u32 candidate, struct AiSummon *summon);
u16 FindUnionFusionMaterials(u32 candidate, struct AiSummon *summon);
u32 GetFieldSpell(void);
u32 GetFieldSpellLocation(void);
s32 ConditionFusion(struct CardEffectArgs *args, u32 target);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
s32 FindAiActivatableCards(struct CardEffectArgs *event, struct CardEffectArgs *link, s32 player, u8 *list);

/* chooses the zone, materials and effect with which the AI makes the summon `candidate` (AiWork.summons); 0 if it
   cannot make it */
s32 PrepareAiSummon(u16 candidate, struct AiSummon *summon) {
    u8 cards[24];
    struct CardEffectArgs args;
    struct CardEffectArgs gate;
    u32 location = LOW_BYTE(candidate);
    s32 i;
    s32 first, second;

    summon->kind = HIGH_BYTE(candidate);
    summon->location = location;
    summon->target = LOCATION_NONE;
    summon->zone = 0;
    summon->material_count = 0;
    switch (HIGH_BYTE(candidate)) {
        case AI_SUMMON_NORMAL: {
            s32 zone = FindFreeMonsterZone(1, 0);
            if (zone == -1) return 0;
            summon->zone = zone;
            return 1;
        }
        case AI_SUMMON_ONE_TRIBUTE: {
            s32 zone;

            first = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON, 0, LOCATION_NONE);
            if (first == LOCATION_NONE) return 0;
            summon->material_count = 1;
            summon->materials[0] = AI_MATERIAL((u8)first, ZONE_GRAVEYARD);
            zone = ZONE_INDEX(LOCATION_CARD(first));
            summon->zone = zone;
            return 1;
        }
        case AI_SUMMON_TWO_TRIBUTES: {
            s32 zone;

            first = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON, 0, LOCATION_NONE);
            second = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON, 0, first);
            if (first == LOCATION_NONE || second == LOCATION_NONE) return 0;
            summon->material_count = 2;
            summon->materials[0] = AI_MATERIAL((u8)first, ZONE_GRAVEYARD);
            summon->materials[1] = AI_MATERIAL((u8)second, ZONE_GRAVEYARD);
            zone = ZONE_INDEX(LOCATION_CARD(first));
            summon->zone = zone;
            return 1;
        }
        case AI_SUMMON_BY_BANISHING:
            return PrepareAiBanishSummon(candidate, summon);
        case AI_SUMMON_RITUAL:
            for (i = 0; i < Duelist[1].hand_count; i++) {
                u32 at = Duelist[1].hand[i];

                if (IS_RITUAL_SPELL(LOCATION_CARD(at).card) && CanActivateOutsideChain(1, at) &&
                    PrepareAiRitualSummon(candidate, summon, at)) {
                    summon->target = at;
                    return 1;
                }
            }
            for (i = 5; i < 10; i++) {
                u32 at = DUEL_FIELD->select.field[1][i];

                if (at != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(at)) &&
                    !LOCATION_CARD(at).face_up && IS_RITUAL_SPELL(LOCATION_CARD(at).card) &&
                    CanActivateOutsideChain(1, at) && PrepareAiRitualSummon(candidate, summon, at)) {
                    summon->target = at;
                    return 1;
                }
            }
            return 0;
        case AI_SUMMON_FUSION:
            for (i = 0; i < Duelist[1].hand_count; i++) {
                u32 at = Duelist[1].hand[i];

                switch (card_number_to_id[LOCATION_CARD(at).card]) {
                    case CARD_POLYMERIZATION:
                    case CARD_ORD_4867:
                    case CARD_POWER_BOND:
                        if (CanActivateOutsideChain(1, at) && FindFusionMaterials(candidate, summon, at)) {
                            summon->target = at;
                            return 1;
                        }
                }
            }
            if (GetFieldSpell() == CARD_FUSION_GATE) {
                gate.player = 1;
                gate.location = GetFieldSpellLocation();
                switch (DUEL_FIELD->select.phase) {
                    case PHASE_MAIN_1:
                    case PHASE_MAIN_2:
                        if (ConditionFusion(&gate, 0) &&
                            FindFusionMaterials(candidate, summon, gate.location)) {
                            summon->target = gate.location;
                            return 1;
                        }
                }
            }
            return 0;
        case AI_SUMMON_GRAVEYARD_FUSION:
            for (i = 0; i < Duelist[1].hand_count; i++) {
                u32 at = Duelist[1].hand[i];

                switch (card_number_to_id[LOCATION_CARD(at).card]) {
                    case CARD_MIRACLE_FUSION:
                    case CARD_DRAGONS_MIRROR:
                        if (CanActivateOutsideChain(1, at) && FindFusionMaterials(candidate, summon, at)) {
                            summon->target = at;
                            return 1;
                        }
                }
            }
            return 0;
        case AI_SUMMON_OWN_RULE:
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_ORD_4380:
                    return FindGateGuardianMaterials(candidate, summon);
                case CARD_VALKYRION_THE_MAGNA_WARRIOR:
                    return FindValkyrionMaterials(candidate, summon);
                case CARD_XY_DRAGON_CANNON:
                case CARD_XYZ_DRAGON_CANNON:
                case CARD_XZ_TANK_CANNON:
                case CARD_YZ_TANK_DRAGON:
                    return FindUnionFusionMaterials(candidate, summon);
                case CARD_ARCHLORD_ZERATO:
                    summon->material_count = 0;
                    for (i = 0; i < 5 && summon->material_count == 0; i++) {
                        u32 at = DUEL_FIELD->select.field[1][i];
                        if (at != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(at))) {
                            enum CardId id = card_number_to_id[LOCATION_CARD(at).card];
                            if (id == CARD_WARRIOR_OF_ZERA &&
                                CanTributeCard(at, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_NONE) &&
                                LOCATION_CARD(at).face_up) {
                                summon->material_count = 1;
                                summon->materials[0] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                                return 1;
                            }
                        }
                    }
                    break;
            }
            return 0;
        case AI_SUMMON_BY_EFFECT: {
            s32 count;

            args.event = 0;
            count = FindAiActivatableCards(&args, NULL, 1, cards);
            for (i = 0; i < count; i++) {
                switch (card_number_to_id[LOCATION_CARD(cards[i]).card]) {
                    AI_SUMMONING_CARD_CASES {
                        s32 targets =
                            CountEffectCandidates(1, card_number_to_id[LOCATION_CARD(cards[i]).card], 0);
                        s32 j;

                        for (j = 0; j < targets; j++) {
                            if (DuelState.chosen[j].location == location) {
                                summon->target = cards[i];
                                return 1;
                            }
                        }
                    }
                }
            }
            return 0;
        }
    }
    return 0;
}
