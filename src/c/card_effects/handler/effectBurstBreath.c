#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 EffectBurstBreath(struct CardEffectArgs *args) {
    s32 player, i;
    if (!args->negated) {
        CleanupCardActions();
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 4; i++) {
                u8 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
                    (u32)LOCATION_U8_CARD(location).def <= (args->targets[1] << 8 | args->targets[0]))
                    SendCardToGraveyard(location,
                                        CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        args->location);
            }
        }
        ProcessCardActions();
    }
    return 0;
}
