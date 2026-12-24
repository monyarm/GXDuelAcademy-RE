#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* destroys every monster on the field the card may target */
s32 DestroyTargetableMonsters(struct CardEffectArgs *args) {
    s32 player, i;

    if (args->negated) return 0;
    CleanupCardActions();
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            u8 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && CallCanTarget(args, location))
                SendCardToGraveyard(
                    location, CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                    args->location);
        }
    }
    ProcessCardActions();
    return 0;
}
