#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* parameter: the location of the card to show */
DEFINE_SCREEN_ACTION(ActionShowCard, 24,
                     LOCATION_CARD(ActionQueue.current.params[0]).card |
                         LOCATION_PLAYER(ActionQueue.current.params[0]) << 16)
