#include "global.h"

s32 GetMonsterCardNumber(u32 player, u32 slot) {
    return (u16)GetCardNumberAtSlot(player, 0, slot);
}
