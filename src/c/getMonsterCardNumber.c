#include "global.h"

s32 GetMonsterCardNumber(u32 a0, u32 a1) {
    return (u16)GetCardNumberAtSlot(a0, 0, a1);
}
