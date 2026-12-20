#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionWitchDoctorOfChaos(struct CardEffectArgs *args) {
    return (u16)CanBanishFromGraveyard(args->player);
}
