#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 TestCardFlag(u32 player, u32 slot, enum CardFlag flag);

s32 ConditionTimeWizard(struct CardEffectArgs *args) {
    u32 location = (*(u16 *)args << 23);
    location >>= 24;
    if (!TestCardFlag(LOCATION_U8_PLAYER(location), LOCATION_SLOT(location), CARD_FLAG_ONCE_PER_TURN_EFFECT))
        return 0;
    if ((s32)CountMonsters(OPPONENT(args->player)) > 0) return 1;
    return 0;
}
