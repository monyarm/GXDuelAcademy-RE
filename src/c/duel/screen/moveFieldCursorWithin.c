#include "global.h"
#include "game/duel.h"

void MoveFieldCursorInMask(enum PickMask mask);

void MoveFieldCursorWithin(enum PickMask mask) {
    MoveFieldCursorInMask(mask);
}
