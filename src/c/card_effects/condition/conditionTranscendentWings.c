#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

/* Winged Kuriboh LV10 is in the hand or the Deck, and 2 other cards that can be sent to the Graveyard in the hand */
s32 ConditionTranscendentWings(struct CardEffectArgs *args, u32 target) {
    s32 count, kuriboh;
    s32 i;

    if (!ConditionCanActivate(args, target)) return 0;
    if (!ConditionSendToGraveyard(args, target)) return 0;
    count = 0;
    kuriboh = LOCATION_NONE;
    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];

        switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
            case CARD_WINGED_KURIBOH_LV10:
                if (kuriboh == LOCATION_NONE) kuriboh = location;
        }
        if (location != kuriboh && location != args->location) count++;
    }
    for (i = 0; i < Duelist[args->player].deck_count; i++) {
        s32 location = Duelist[args->player].deck[i];

        switch (card_number_to_id[LOCATION_CARD(location).card]) {
            case CARD_WINGED_KURIBOH_LV10:
                if (kuriboh != LOCATION_NONE && LOCATION_SLOT(LOCATION_CARD(kuriboh).zone) == ZONE_HAND)
                    count++;
                kuriboh = location;
        }
    }
    if (kuriboh != LOCATION_NONE && count > 1) return 1;
    return 0;
}
