#include "global.h"
#include "structs/AiSpecialCard.h"
#include "structs/EffectContext.h"

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 EffectKingOfTheSkullServants(struct Struct0 *a0, u32 a1) {
    if (EffectContext.handler_step == 128) {
        if (CountEmptyFieldSlots((u32)(a0->field_0.byte << 31) >> 31) != 0) {
            if (ConditionCanActivate(a0, a1) << 16 != 0) {
                RecordMonsterSet((u32)(a0->field_0.byte << 31) >> 31, (u32)(a0->field_0.half << 23) >> 24, 1,
                                 4);
                return 10;
            }
        }
    }
    return 0;
}
