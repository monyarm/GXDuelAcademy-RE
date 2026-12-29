#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CountCardInZones(enum CardId card, u32 exclude, u32 players, enum ZoneMask zones,
                     enum CardStateMask states, u32 unused);
s32 TryTriggerCardEffect(u32 trigger, u32 value);

/* the effect of the attacked monster, unless one of these cards prevents it */
u32 ResolveAfterDamageCalculation(s32 player) {
    if (BattleState.target_battle_effect) {
        s32 triggers = 1;

        if (BattleState.sides[player].race == TYPE_FIEND &&
            CountCardInZones(CARD_ORD_5301, LOCATION_NONE, (u16)PLAYER_MASK(player), ZONE_MASK_MONSTER, 14,
                             0) > 0)
            triggers = 0;
        if (PLACE_ZONE(LOCATION_CARD(BattleState.target).zone) != ZONE_MONSTER) {
            switch (card_number_to_id[LOCATION_CARD(BattleState.target).card]) {
                case CARD_ORD_4769:
                case CARD_SLATE_WARRIOR:
                    triggers = 0;
            }
            switch (card_number_to_id[LOCATION_CARD(BattleState.attacker).card]) {
                case CARD_HARPIE_LADY_2:
                case CARD_ANCIENT_GEAR_BEAST:
                    triggers = 0;
            }
        }
        if (triggers)
            TryTriggerCardEffect(EFFECT_TRIGGER(OPPONENT(player), CARD_EFFECT_EVENT_POSITION_CHANGED,
                                                ORIGIN_MONSTER, BattleState.target),
                                 0);
    }
    return 1;
}
