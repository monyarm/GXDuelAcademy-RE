#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

void QueueActionParams(enum Action action, u16 param0, u32 param1);
void AddEffectTarget(struct CardEffectArgs *args, u8 location);

s32 SelectEffectTarget(struct CardEffectArgs *args, u32 location) {
    if (!args->player) PlaySfx(SOUND_CONFIRM);
    QueueActionParams(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), location, 1);
    AddEffectTarget(args, location);
    return 1;
}
