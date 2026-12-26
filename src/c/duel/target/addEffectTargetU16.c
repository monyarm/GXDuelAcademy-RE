#include "global.h"
#include "structs/CardEffectArgs.h"

void AddEffectTarget(struct CardEffectArgs *args, u8 location);

/* adds the low byte of a halfword and then its high byte */
void AddEffectTargetU16(struct CardEffectArgs *args, u16 value) {
    AddEffectTarget(args, value);
    AddEffectTarget(args, HIGH_BYTE(value));
}
