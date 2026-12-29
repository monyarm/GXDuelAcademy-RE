#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "characters.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/SysState.h"

u16 CardIdToNumber(u16 id);
u16 HasZoneForSpellTrap(u32 player, u16 card);
s32 CanActivateAsCard(struct CardEffectArgs *response, struct CardEffectArgs *args, u32 player, u32 location);
s32 CanPayLifePoints(u32 player, s32 location, u32 cost);
const char *GetCardName(u32 location);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 place);
void PayForChainEnergy(u32 player);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);
u16 CanActivateInResponse(struct CardEffectArgs *args, s32 location);

static inline u32 ZoneOf(u8 location) {
    return PLACE_ZONE(LOCATION_U8_CARD(location).zone);
}

static inline void GetFieldCard(s32 i, u32 *location) {
    *location = DUEL_FIELD->select.field[1][i];
}

/* the AI answers with that card if it can: one of six Spell Cards from its hand (all but Mystical Space Typhoon
   only just before damage calculation, against a monster in Attack Position), any of them from its field; whether it
   did */
s32 TryActivateResponseCard(struct CardEffectArgs *args, u16 id, u16 chained) {
    s32 i;
    s32 k;
    const u16 *ids = card_number_to_id;

    switch (id) {
        case CARD_GRACEFUL_DICE:
        case CARD_RUSH_RECKLESSLY:
        case CARD_THE_RELIABLE_GUARDIAN:
        case CARD_LIMITER_REMOVAL:
        case CARD_THE_BIG_MARCH_OF_ANIMALS: {
            u16 target;

            if (DUEL_FIELD->select.turn <= 1u) return 0;
            if (DUEL_FIELD->select.phase > PHASE_BATTLE) return 0;
            if (args->event != CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION) return 0;
            if ((u8)(target = args->event_value_2) != LOCATION_NONE &&
                LOCATION_CARD((u8)(target = args->event_value_2)).defense_position)
                return 0;
        }
        case CARD_MYSTICAL_SPACE_TYPHOON:
            if (!HasZoneForSpellTrap(1, CardIdToNumber(id))) break;
            if (DUEL_FIELD->select.turn_player != 1) break;
            for (k = 0; k < Duelist[1].hand_count; k++) {
                u32 at = Duelist[1].hand[k];

                if (ids[LOCATION_U8_CARD(at).card] == id && CanActivateAsCard(args, NULL, 1, at) &&
                    CanPayLifePoints(1, at, 0)) {
                    ClearShownQuote(QUOTE_SPELL);
                    SayDuelQuote(SysState.duel_opponent, QUOTE_SPELL, GetCardName(at), NULL);
                    ActionMoveCard(at, CARD_PLACE(1, ZONE_SPELL_TRAP, FindEmptySpellTrapZone(1), 1, 0));
                    PayForChainEnergy(1);
                    TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(1, args->event, ORIGIN_HAND, at),
                                                     HALVES(args->event_value, args->event_value_2));
                    return 1;
                }
            }
            break;
    }
    for (i = 0; i < 10; i++) {
        u32 at;
        u16 usable;

        GetFieldCard(i, &at);
        if (at == LOCATION_NONE) continue;
        if (IS_TOKEN_SLOT(LOCATION_SLOT(at))) continue;
        if (ids[LOCATION_U8_CARD(at).card] != id) continue;
        if (TestCardFlagAt(at, CARD_FLAG_IN_CHAIN)) continue;
        if (chained) usable = CanActivateInResponse(args, at);
        else usable = CanActivateAsCard(args, NULL, 1, at);
        switch (PLACE_ZONE(LOCATION_U8_CARD(at).zone)) {
            case ZONE_MONSTER:
                if (!LOCATION_U8_CARD(at).face_up) usable = 0;
                break;
            case ZONE_SPELL_TRAP:
                if (LOCATION_U8_CARD(at).face_up) usable = 0;
                break;
        }
        if (!usable) continue;
        if (chained) QueueAction(PLAYER_ACTION(1, ACTION_SHOW_CHAIN));
        switch (ZoneOf(at)) {
            case ZONE_SPELL_TRAP:
                QueueActionParam(PLAYER_ACTION(1, ACTION_FLIP_CARD), at);
                ClearShownQuote(QUOTE_TRAP);
                SayDuelQuote(SysState.duel_opponent, QUOTE_TRAP, GetCardName(at), NULL);
                break;
            case ZONE_MONSTER:
                QueueActionParam(PLAYER_ACTION(1, ACTION_REFRESH_SELECTED_CARD), at);
                ClearShownQuote(QUOTE_EFFECT);
                SayDuelQuote(SysState.duel_opponent, QUOTE_EFFECT, GetCardName(at), NULL);
                break;
        }
        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(1, args->event, ORIGIN_SET, at),
                                         HALVES(args->event_value, args->event_value_2));
        return 1;
    }
    return 0;
}
