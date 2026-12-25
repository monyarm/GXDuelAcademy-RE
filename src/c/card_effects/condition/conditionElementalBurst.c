#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionElementalBurst(struct CardEffectArgs *args) {
    u8 tributes[8];
    s32 i;
    s32 count = 0;
    if (!IsTributingAllowed(args)) return 0;
    for (i = 0; i < 5; i++) {
        u32 location = TargetSelect.field[args->player][i];
        if (location != LOCATION_NONE && (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location))
            tributes[count++] = location;
    }
    if (count <= 3) return 0;
    return (u16)CoversFourElements(tributes, count);
}
