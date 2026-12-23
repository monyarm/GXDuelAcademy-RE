#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CostTributeMonster(struct CardEffectArgs *args) {
    s32 location;
    switch (EffectContext.cost_step) {
        case 0:
            if (args->player) {
                F_08026B74(args->player, 255, 3, args->location);
                EffectContext.cost_step = 10;
                break;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ALTAR_FOR_TRIBUTE:
                case CARD_ULTIMATE_BASEBALL_KID:
                    AskQuestion(str_select_monster_on_the_field_to_send_to_t);
                    break;
                default:
                    AskQuestion(str_select_monster_to_offer_as_a_tribute);
                    break;
            }
            EffectContext.cost_step++;
            break;
        case 1:
            if (!PickFieldLocation(PICK_MONSTER)) break;
            location = DUEL_FIELD->select.picked_location;
            if ((u16)CanTributeCard(location, 3, args->location)) {
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_CANNON_SOLDIER:
                    case CARD_TOON_CANNON_SOLDIER:
                        TributeCard(args->player, location, args->location);
                        return 1;
                    case CARD_CATAPULT_TURTLE:
                        CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args);
                        if (LOCATION_CARD(location).face_up) {
                            AddEffectTargetU16(args, F_080E22EC(LOCATION_CARD(location).atk));
                        } else {
                            AddEffectTargetU16(
                                args,
                                F_080E22EC(CARD_STATS_ATK(card_stats[LOCATION_CARD(location).card]) * 10));
                        }
                        TributeCard(args->player, location, args->location);
                        return 1;
                    case CARD_ALTAR_FOR_TRIBUTE:
                        CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args);
                        if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
                            AddEffectTargetU16(args, 0);
                        } else {
                            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                                case CARD_EMBODIMENT_OF_APOPHIS:
                                case CARD_METAL_REFLECT_SLIME:
                                case CARD_ORD_5935:
                                case CARD_ORD_5935 + 218:
                                    AddEffectTargetU16(args, 0);
                                    break;
                                default:
                                    AddEffectTargetU16(args, GetOriginalAtk(location));
                                    break;
                            }
                        }
                        MoveCardToGraveyard(args->player, location, args->location);
                        return 1;
                    case CARD_GRAVEKEEPERS_CANNONHOLDER:
                        if (CanTargetGravekeepersCannonholder(args, location)) {
                            TributeCard(args->player, location, args->location);
                            return 1;
                        }
                        break;
                    case CARD_ANTI_AIRCRAFT_FLOWER:
                        if (CanTargetAntiAircraftFlower(args, location)) {
                            TributeCard(args->player, location, args->location);
                            return 1;
                        }
                        break;
                    case CARD_MAN_THRO_TRO:
                        if (location != LOCATION_NONE && (u16)CanTributeCard(location, 3, args->location)) {
                            TributeCard(args->player, location, args->location);
                            return 1;
                        }
                        break;
                    case CARD_ULTIMATE_BASEBALL_KID:
                        if (CanTargetUltimateBaseballKid(args, location)) {
                            MoveCardToGraveyard(args->player, location, args->location);
                            return 1;
                        }
                        break;
                    case CARD_CASTLE_GATE:
                        if (CanTargetCastleGate(args, location)) {
                            CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args);
                            AddEffectTargetU16(args, GetOriginalAtk(location));
                            TributeCard(args->player, location, args->location);
                            return 1;
                        }
                        break;
                    default:
                        if (args->location != location) {
                            TributeCard(args->player, location, args->location);
                            return 1;
                        }
                        break;
                }
            }
            PlaySfx(3);
            break;
        case 10:
            return 1;
    }
    return 0;
}
