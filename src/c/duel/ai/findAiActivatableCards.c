#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

s32 CanActivateOutsideChain(u32 player, u32 location);
s32 CanActivateAsCard(struct CardEffectArgs *event, struct CardEffectArgs *link, u32 player, u32 location);

/* lists the Spells and Traps of `player` that can be activated now, without the ones whose cost would leave the AI
   under 200 LP; `event` and `link` as for CanActivateAsCard */
s32 FindAiActivatableCards(struct CardEffectArgs *event, struct CardEffectArgs *link, s32 player, u8 *list) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 at = Duelist[player].hand[i];

        if (CARD_STATS_RACE(card_stats[LOCATION_CARD(at).card]) == TYPE_SPELL &&
            CanActivateOutsideChain(player, at))
            list[count++] = at;
    }
    for (i = 0; i < 11; i++) {
        u32 at = DUEL_FIELD->select.field[player][i];

        if (at == LOCATION_NONE) continue;
        if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(at))) continue;
        switch (PLACE_ZONE(LOCATION_CARD(at).zone)) {
            case ZONE_MONSTER:
                if (CanActivateOutsideChain(player, at)) list[count++] = at;
                break;
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                if (CARD_STATS_RACE(card_stats[LOCATION_CARD(at).card]) == TYPE_TRAP &&
                    CanActivateAsCard(event, link, player, at))
                    list[count++] = at;
                break;
        }
    }
    for (i = 0; i < count;) {
        u32 cost = 0;

        switch (card_number_to_id[LOCATION_CARD(list[i]).card]) {
            case CARD_PREMATURE_BURIAL:
                cost = 800;
                break;
            case CARD_AUTONOMOUS_ACTION_UNIT:
                cost = 1500;
                break;
        }
        if (Duelist[1].life_points < cost + 200) {
            s32 j;

            count--;
            for (j = i; j < count; j++) list[j] = list[j + 1];
        } else i++;
    }
    return count;
}
