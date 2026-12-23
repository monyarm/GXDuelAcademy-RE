#include "global.h"
#include "structs/CardEffectArgs.h"

void AddEffectTarget(struct CardEffectArgs *args, u8 location) {
    if (args == NULL) return;
    args->targets[args->target_count] = location;
    args->target_count++;
}
