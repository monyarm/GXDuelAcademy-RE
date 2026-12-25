#include "global.h"
#include "game/action.h"

DEFINE_TWO_STEP_ACTION(ActionShowTurnPass,
                       StartCardAnimation(NULL, CARD_ANIMATION_TURN_PASS + ACTION_PLAYER_INDEX()))
