#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

u32 CallCanTarget(struct CardEffectArgs *args, u32 target);

/* player 1 has a monster the card can target; always so for the cards that bring their own */
s32 HasTargetForAi(u16 location) {
    struct CardEffectArgs args;
    s32 i;

    args.player = 1;
    args.location = location;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_PREMATURE_BURIAL:
        case CARD_SNATCH_STEAL:
        case CARD_AUTONOMOUS_ACTION_UNIT:
            return 1;
    }
    for (i = 0; i < 5; i++) {
        u32 target = DUEL_FIELD->select.field[1][i];
        if (target != LOCATION_NONE && CallCanTarget(&args, target)) return 1;
    }
    return 0;
}
