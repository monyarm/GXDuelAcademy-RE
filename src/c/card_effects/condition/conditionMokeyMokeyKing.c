#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* a Mokey Mokey in the Graveyard */
s32 ConditionMokeyMokeyKing(struct CardEffectArgs *args, u32 target) {
    s32 i;

    if (!ConditionCanActivate(args, target)) return 0;
    if (NoEmptyFieldSlots(args->player)) return 0;
    for (i = 0; i < Duelist[args->player].graveyard_count; i++) {
        u8 location = Duelist[args->player].graveyard[i];

        switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
            case CARD_MOKEY_MOKEY:
                return 1;
        }
    }
    return 0;
}
