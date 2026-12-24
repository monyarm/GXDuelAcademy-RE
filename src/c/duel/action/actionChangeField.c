#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

DEFINE_SCREEN_ACTION(ActionChangeField, DUEL_SCREEN_FIELD,
                     ActionQueue.current.params[0] != LOCATION_NONE
                         ? LOCATION_CARD(ActionQueue.current.params[0]).card
                         : 0)
