#include "global.h"
#include "structs/TextState.h"

u16 GetMonsterCardNumber(u32 player, u32 zone);
s32 IsMonsterFaceUp(u32 player, u32 zone);

extern const u16 card_total_number;

/* always 0 */
s32 CanSwitchEquip(u32 a, u16 where) {
    s32 player = (u8)where, zone = HIGH_BYTE(where);
    u16 card = GetMonsterCardNumber(player, zone);

    if (zone > 4 && IsMonsterFaceUp(player, zone) && card == card_total_number) return 0;
    return 0;
}
