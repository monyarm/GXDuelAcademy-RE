#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectHarpieLady3(struct CardEffectArgs *args) {
    if (args->unk_4 != args->location) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), (u8)args->unk_4);
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_UNK_82), (u8)args->unk_4, 5);
    }
    if (args->unk_6 != args->location) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), (u8)args->unk_6);
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_UNK_82), (u8)args->unk_6, 5);
    }
    return 0;
}
