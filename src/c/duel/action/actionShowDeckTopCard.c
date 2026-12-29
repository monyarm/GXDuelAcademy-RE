#include "global.h"
#include "game/action.h"

DEFINE_SCREEN_ACTION(ActionShowDeckTopCard, DUEL_SCREEN_CARD_CUT_IN,
                     SCREEN_PARAMS(ActionQueue.current.params[0], CUT_IN_DECK_TOP_CARD))
