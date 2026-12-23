#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectShuffleSelfIntoDeck(struct CardEffectArgs *args) {
    u8 unused[0x200];
    if (args->sub_event == 4) {
        F_0801859C(args->player, args->location, 1, LOCATION_CARD(args->location).card);
        QueueAction(PLAYER_ACTION(args->location & 0x80, ACTION_SHUFFLE_DECK));
    }
    return 0;
}
