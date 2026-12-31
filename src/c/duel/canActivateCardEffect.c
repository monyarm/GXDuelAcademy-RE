#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 FindCardEffect(u16 card);
s32 GetSpellSpeed(u16 card);
s32 IsFlipEffectMonster(u16 card);
s32 IsUnionMonster(u16 card);
s32 ActsInDamageStep(u16 card);
u16 HasZoneForSpellTrap(u32 player, u16 card);
u16 CanPayLifePoints(u32 player, u32 location, u32 amount);
u16 CanTriggerCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link);
s32 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 first_only);
u16 ConditionSendToGraveyard(struct CardEffectArgs *args, u32 target);

#define THE_CARD      LOCATION_CARD(args->location)
#define SELECT        DUEL_FIELD->select
#define IS_OWN_TURN() (SELECT.turn_player == LOCATION_PLAYER(THE_CARD.zone))

/* whether the card of `args` may activate its effect now, on its own (`link` is NULL) or in response to
   the chain link `link` */
u16 CanActivateCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link) {
    u16 card = THE_CARD.card;

    FindCardEffect(card); /* the result is not used */
    if (TestCardFlagAt(args->location, CARD_FLAG_NEGATED)) return 0;
    if (link) {
        if (GetSpellSpeed(card) < GetSpellSpeed(LOCATION_CARD(link->location).card)) return 0;
        if (GetSpellSpeed(card) == 1) return 0;
        if (IsFlipEffectMonster(card)) return 0;
        switch (PLACE_ZONE(THE_CARD.zone)) {
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
                break;
            case ZONE_HAND:
                if (!IS_OWN_TURN()) return 0;
                if (CARD_STATS_RACE(card_stats[THE_CARD.card]) != TYPE_SPELL) return 0;
                if (CARD_STATS_SUBTYPE(card_stats[THE_CARD.card]) != SUBTYPE_QUICK_PLAY) return 0;
                break;
            default:
                return 0;
        }
    }
    if (!CanPayLifePoints(args->player, args->location, 0)) return 0;
    switch (args->event) {
        case CARD_EFFECT_EVENT_BATTLE_DAMAGE:
            switch (card_number_to_id[card]) {
                case CARD_NUMINOUS_HEALER:
                case CARD_ATTACK_AND_RECEIVE:
                case CARD_SEBEKS_BLESSING:
                case CARD_INFERNO_TEMPEST:
                    break;
                default:
                    return 0;
            }
            break;
        case CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION:
            if (!ActsInDamageStep(card)) return 0;
            break;
        case CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE:
            return 0;
        case CARD_EFFECT_EVENT_18:
            switch (card_number_to_id[card]) {
                case CARD_INJECTION_FAIRY_LILY:
                case CARD_SASUKE_SAMURAI:
                    break;
                default:
                    return 0;
            }
            break;
    }
    switch (PLACE_ZONE(THE_CARD.zone)) {
        case ZONE_HAND:
            if (args->event != 0 && GetSpellSpeed(card) <= 1) return 0;
            if (CARD_STATS_RACE(card_stats[card]) == TYPE_TRAP) return 0;
            if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL) {
                if (!HasZoneForSpellTrap(args->player, card)) return 0;
            } else switch (card_number_to_id[THE_CARD.card]) {
                    case CARD_KURIBOH:
                    case CARD_THUNDER_DRAGON:
                    case CARD_THEINEN_THE_GREAT_SPHINX:
                        break;
                    default:
                        return 0;
                }
            break;
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD: {
            u16 ready = !THE_CARD.face_up;

            if (ready && CARD_STATS_RACE(card_stats[THE_CARD.card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[THE_CARD.card]) != SUBTYPE_QUICK_PLAY)
                switch (SELECT.phase) {
                    case PHASE_MAIN_1:
                    case PHASE_MAIN_2:
                        break;
                    default:
                        ready = 0;
                }
            if (!TestCardFlagAt(args->location, CARD_FLAG_SET_CARD_READY)) {
                ready = 0;
                if (CARD_STATS_RACE(card_stats[THE_CARD.card]) == TYPE_TRAP &&
                    CountCardInZones(CARD_CATHEDRAL_OF_NOBLES, LOCATION_NONE,
                                     PLAYER_MASK(LOCATION_PLAYER(THE_CARD.zone)), ZONE_MASK_SPELL_TRAP,
                                     STATE_ACTIVE, 1))
                    ready = !THE_CARD.face_up;
            }
            switch (card_number_to_id[THE_CARD.card]) {
                case CARD_ORD_4851:
                case CARD_CATHEDRAL_OF_NOBLES:
                case CARD_PITCH_BLACK_POWER_STONE:
                case CARD_MASS_DRIVER:
                case CARD_SPARK_GUN:
                    if (args->event == 0 && args->origin == ORIGIN_FACE_UP && IS_OWN_TURN())
                        switch (GetSpellSpeed(THE_CARD.card)) {
                            case 0:
                                break;
                            case 1:
                                switch (SELECT.phase) {
                                    case PHASE_MAIN_1:
                                    case PHASE_MAIN_2:
                                        ready = 1;
                                }
                                break;
                            default:
                                ready = 1;
                        }
                    break;
                case CARD_INSPECTION:
                case CARD_SENRI_EYE:
                case CARD_RECYCLE:
                    switch (args->event) {
                        case 0:
                        case STANDBY_PHASE:
                            if (SELECT.phase == PHASE_STANDBY) ready = 1;
                    }
                    break;
                case CARD_WAVE_MOTION_CANNON:
                    if (args->event == 0 && IS_OWN_TURN()) switch (SELECT.phase) {
                            case PHASE_MAIN_1:
                            case PHASE_MAIN_2:
                                ready = ConditionSendToGraveyard(0, 0);
                        }
                    break;
            }
            if (IsUnionMonster(THE_CARD.card)) ready = 1;
            if (!ready) return 0;
            break;
        }
        case ZONE_MONSTER:
            if (CARD_STATS_RACE(card_stats[THE_CARD.card]) > TYPE_REPTILE) return 0;
            break;
        case ZONE_GRAVEYARD:
            if (card_number_to_id[THE_CARD.card] != CARD_RETURN_ZOMBIE) return 0;
            break;
        case ZONE_DECK:
            if (card_number_to_id[THE_CARD.card] != CARD_THEINEN_THE_GREAT_SPHINX) return 0;
            break;
        default:
            return 0;
    }
    return CanTriggerCardEffect(args, link);
}
