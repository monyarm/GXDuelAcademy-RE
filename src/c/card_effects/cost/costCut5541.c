#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

// used only by cut card 5541 (Reversal Quiz); names from the Konami card id (YGOPRODeck)
s32 CostCut5541(struct CardEffectArgs *args) {
    s32 i, zone;
    CleanupCardActions();
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        SendCardToGraveyard(Duelist[args->player].hand[i], CARD_DESTINATION_GRAVEYARD, args->location);
    }
    for (i = 0; i < 2; i++) {
        for (zone = 0; zone <= ZONE_FIELD; zone++) {
            u32 location = DUEL_FIELD->select.field[i][zone];
            if (location != LOCATION_NONE)
                SendCardToGraveyard(location, CARD_DESTINATION_GRAVEYARD, args->location);
        }
    }
    ProcessCardActions();
    return 1;
}
