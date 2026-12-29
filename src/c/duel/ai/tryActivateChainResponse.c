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

/* the AI chains that card to the effect of `args` if it can: Mystical Space Typhoon from its hand, any of them from its
   Spell & Trap Zone; whether it did */
s32 TryActivateChainResponse(struct CardEffectArgs *response, struct CardEffectArgs *args, u16 id) {
    s32 i;

    if (id == CARD_MYSTICAL_SPACE_TYPHOON && HasZoneForSpellTrap(1, CardIdToNumber(id))) {
        for (i = 0; i < Duelist[1].hand_count; i++) {
            u32 location = Duelist[1].hand[i];

            if (card_number_to_id[LOCATION_CARD(location).card] == id &&
                CanActivateAsCard(response, args, 1, location) && CanPayLifePoints(1, location, 0)) {
                QueueAction(PLAYER_ACTION(1, ACTION_SHOW_CHAIN));
                ClearShownQuote(QUOTE_SPELL);
                SayDuelQuote(SysState.duel_opponent, QUOTE_SPELL, GetCardName(location), NULL);
                ActionMoveCard(location, CARD_PLACE(1, ZONE_SPELL_TRAP, FindEmptySpellTrapZone(1), 1, 0));
                PayForChainEnergy(1);
                TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(1, response->event, ORIGIN_HAND, location),
                                                 HALVES(response->event_value, response->event_value_2));
                return 1;
            }
        }
    }
    for (i = 5; i < 10; i++) {
        u32 location = DUEL_FIELD->select.field[1][i];

        if (location != LOCATION_NONE && card_number_to_id[LOCATION_CARD(location).card] == id &&
            CanActivateAsCard(response, args, 1, location)) {
            QueueAction(PLAYER_ACTION(1, ACTION_SHOW_CHAIN));
            QueueActionParam(PLAYER_ACTION(1, ACTION_FLIP_CARD), location);
            ClearShownQuote(QUOTE_TRAP);
            SayDuelQuote(SysState.duel_opponent, QUOTE_TRAP, GetCardName(location), NULL);
            TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(1, response->event, ORIGIN_SET, location),
                                             HALVES(response->event_value, response->event_value_2));
            return 1;
        }
    }
    return 0;
}
