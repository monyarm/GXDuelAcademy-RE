#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionWitchDoctorOfChaos(struct CardEffectArgs *args) {
    return (u16)F_0802D1C0(args->player);
}
