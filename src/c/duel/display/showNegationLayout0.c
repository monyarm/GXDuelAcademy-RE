#include "global.h"
#include "game/card_animation.h"

DEFINE_SHOW_NEGATION(ShowNegationLayout0, GetPlacePoint, 8,
                     if (zone == ZONE_SPELL_TRAP && player == 0) x = left + 6;)
