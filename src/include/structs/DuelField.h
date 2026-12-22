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

#endif
