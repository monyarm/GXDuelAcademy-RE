#include "global.h"
#include "game/duel.h"

void RequestDiscardExcept(u32 player, u32 count, u16 unused, u16 by_opponent, u32 except);

void PromptDiscard(u32 player, u32 count, u16 unused, u16 by_opponent) {
    RequestDiscardExcept(player, count, unused, by_opponent, LOCATION_NONE);
}
