#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

u16 CanActivateInResponse(struct CardEffectArgs *link, s32 location);
u16 CanActivateAfterEvent(s32 player, s32 location, struct CardEffectArgs *event);
u16 CanActivateCardEffect(struct CardEffectArgs *args, struct CardEffectArgs *link);

/* whether the player could answer the last link of the chain (chained) or an event */
s32 HasCardThatCanRespond(struct CardEffectArgs *link, s32 player, u16 chained) {
    s32 i;

    for (i = 0; i < 10; i++) {
        s32 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE) {
            u32 usable;

            if (chained) usable = CanActivateInResponse(link, location);
            else usable = CanActivateAfterEvent(player, location, link);
            if (usable) return 1;
        }
    }
    if (DUEL_FIELD->select.turn_player == player) {
        for (i = 0; i < Duelist[player].hand_count; i++) {
            s32 location = Duelist[player].hand[i];

            if (location != LOCATION_NONE) {
                u32 usable;

                if (chained) usable = CanActivateInResponse(link, location);
                else usable = CanActivateAfterEvent(player, location, link);
                if (usable) return 1;
            }
        }
    }
    if (!chained && DUEL_FIELD->select.turn_player == player) {
        for (i = 0; i < Duelist[player].graveyard_count; i++) {
            u32 location = Duelist[player].graveyard[i];

            if (location != LOCATION_NONE) {
                struct CardEffectArgs own = *link;

                own.location = location;
                own.player = player;
                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                    case CARD_SINISTER_SERPENT:
                    case CARD_RETURN_ZOMBIE:
                        if (CanActivateCardEffect(&own, NULL)) return 1;
                }
            }
        }
    }
    return 0;
}
