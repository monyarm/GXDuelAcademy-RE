#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

s32 CountCardInEffect(u32 player, enum CardId card, s32 exclude);

s32 ConditionMonsterSentToGraveyard(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    u16 player = LOCATION_PLAYER(args->event_value);

    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_ORD_4940:
            if (player != args->player) return 0;
            return 1;
        case CARD_ORD_4941:
            if (player != args->player) return 0;
            return 1;
        case CARD_ORD_4942:
            return 1;
        case CARD_ORD_4943:
            if (target && CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(target->location).card]) == SUBTYPE_FIELD)
                return 1;
            return 0;
        case CARD_ORD_4944:
            if (target && CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(target->location).card]) == SUBTYPE_CONTINUOUS)
                return 1;
            return 0;
        case CARD_ORD_4945:
            if (target && CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) == TYPE_TRAP &&
                CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(target->location).card]) == SUBTYPE_CONTINUOUS)
                return 1;
            return 0;
        case CARD_NUMINOUS_HEALER:
        case CARD_ATTACK_AND_RECEIVE:
            switch (args->event) {
                case CARD_EFFECT_EVENT_BATTLE_DAMAGE:
                    if (LOCATION_PLAYER(LOCATION_CARD((u8)args->event_value_2).zone) ==
                        OPPONENT(args->player))
                        return 1;
                    return 0;
                case CARD_EFFECT_EVENT_DAMAGE:
                    if (args->event_value_2 == args->player) return 1;
                    return 0;
            }
            return 0;
        case CARD_ORD_4947:
            if (player == args->player) return 0;
            if (CountCardInEffect(OPPONENT(args->player), CARD_ORD_4947, LOCATION_NONE) > 0) return 0;
            return 1;
        case CARD_ORD_4948:
            if (player != args->player) return 0;
            if (CountCardInEffect(OPPONENT(args->player), CARD_ORD_4948, LOCATION_NONE) > 0) return 0;
            return 1;
        case CARD_MICHIZURE: {
            u16 location = (u8)args->event_value;
            u8 zone = args->event_value >> 8 & 127;
            u16 slot;

            if (zone == ZONE_MONSTER || zone == ZONE_NONE) {
                if (location == LOCATION_NONE) return 0;
                slot = LOCATION_SLOT(location) - 100;
                if (slot <= 26) return 0;
                if (LOCATION_PLAYER(location) != args->player) return 0;
                if (!CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card])) break;
                return 1;
            }
            return 0;
        }
    }
    return 0;
}
