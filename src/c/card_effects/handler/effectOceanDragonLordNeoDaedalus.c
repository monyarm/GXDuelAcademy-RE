#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);

/* both duelists' hands and fields go to the Graveyard, but for this card */
s32 EffectOceanDragonLordNeoDaedalus(struct CardEffectArgs *args) {
    s32 player, i;

    CleanupCardActions();
    for (player = 0; player < 2; player++) {
        enum CardDestination destination = CARD_DESTINATION_GRAVEYARD;

        for (i = 0; i < Duelist[player].hand_count; i++) {
            s32 location = Duelist[player].hand[i];

            if (location != LOCATION_NONE && location != args->location)
                SendCardToGraveyard(location, CARD_MOVE_BY(args->player) | destination, args->location);
        }
        for (i = 0; i < 11; i++) {
            s32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && location != args->location)
                SendCardToGraveyard(location, CARD_MOVE_BY(args->player) | destination, args->location);
        }
    }
    ProcessCardActions();
    return 0;
}
