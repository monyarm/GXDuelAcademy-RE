#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void DrawCards(u32 player, u32 count);

/* draws a card, and one more for each face-up Bokoichi the Freightening Car */
enum EffectHandlerStep EffectDekoichiTheBattlechantedLocomotive(struct CardEffectArgs *args)
{
    s32 count = 1;
    s32 i;

    if (!args->negated) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[args->player][i];
            if (location != LOCATION_NONE && location != args->location) {
                u32 slot = LOCATION_SLOT(location);
                if (!IS_TOKEN_SLOT_U32(slot)) { /* not a token */
                    switch (card_number_to_id[Duelist[LOCATION_U8_PLAYER(location)].cards[slot].card]) {
                        case CARD_BOKOICHI_THE_FREIGHTENING_CAR:
                            if (Duelist[LOCATION_U8_PLAYER(location)].cards[slot].face_up) count++;
                    }
                }
            }
        }
        DrawCards(args->player, count);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
