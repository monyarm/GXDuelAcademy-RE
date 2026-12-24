#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 TestCardFlag(u32, u32, u32);

s32 ConditionTimeWizard(struct CardEffectArgs *args) {
    u32 location = (*(u16 *)args << 23);
    location >>= 24;
    if (TestCardFlag(location >> 7, LOCATION_SLOT(location), CARD_FLAG_ONCE_PER_TURN_EFFECT) << 16 == 0)
        return 0;
    if ((s32)CountMonsters(OPPONENT(args->player)) > 0) return 1;
    return 0;
}
