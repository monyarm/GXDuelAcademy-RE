#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

DEFINE_SCREEN_ACTION(F_0801F164, DUEL_SCREEN_UNK_32,
                     ActionQueue.current.params[0] != LOCATION_NONE
                         ? LOCATION_CARD(ActionQueue.current.params[0]).card
                         : 0)
