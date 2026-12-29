#ifndef DUEL_FIELD_H
#define DUEL_FIELD_H

#include "structs/Duelist.h"
#include "structs/TargetSelect.h"

/* TargetSelect follows the two duelists, and much code addresses it from Duelist: old_agbcc then
   loads the base and the offset as two pool words, which naming TargetSelect itself does not give. */
struct DuelField
{
    struct Duelist duelist[2];
    struct TargetSelect select;
};
#define DUEL_FIELD ((struct DuelField *)Duelist)

/* a function, not a comparison in place: ConditionSenriEye and ConditionRecycle keep its result in a register of its own */
static inline s32 IsOutsideStandbyPhase(void) {
    return DUEL_FIELD->select.phase != PHASE_STANDBY;
}

#endif
