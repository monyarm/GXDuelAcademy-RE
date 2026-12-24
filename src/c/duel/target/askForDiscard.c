#include "global.h"
#include "game/discard.h"

DEFINE_DISCARD_STEP(AskForDiscard, EFFECT_LIST_HAND, except)

DEFINE_DISCARD_STEP(AskForDiscardExcept, EFFECT_LIST_EMPTY, -1)
