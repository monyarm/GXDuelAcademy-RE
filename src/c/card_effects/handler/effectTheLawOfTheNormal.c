#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 source);
s32 CanTargetTheLawOfTheNormal(struct CardEffectArgs *args, u32 target);

static inline s32 HandCount(s32 player) {
    return Duelist[player].hand_count;
}

static inline CardDestination16 MovedBy(u32 player, CardDestination16 destination) {
    return CARD_MOVE_BY(player) | destination;
}

s32 EffectTheLawOfTheNormal(struct CardEffectArgs *args) {
    s32 player, i;

    if (args->negated) return 0;
    CleanupCardActions();
    for (player = 0; player < 2; player++) {
        for (i = 0; i < HandCount(player); i++) {
            s32 location = Duelist[player].hand[i];

            SendCardToGraveyard(location, MovedBy(args->player, CARD_DESTINATION_GRAVEYARD), args->location);
        }
    }
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 11; i++) {
            s32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && CanTargetTheLawOfTheNormal(args, location))
                SendCardToGraveyard(
                    location, CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                    args->location);
        }
    }
    ProcessCardActions();
    return 0;
}
