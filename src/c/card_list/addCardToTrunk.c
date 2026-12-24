#include "global.h"
#include "structs/SaveData.h"
u32 GetCardEffectFlags(u16 card);

/* up to 254 of a card */
void AddCopiesToTrunk(u16 card, s32 count) {
    struct SaveData *save = &SaveData;
    s32 i = card - 1;
    u8 owned = save->cards[i].count;

    if (owned == 0) {
        save->cards[i].obtained = 1;
        save->cards[i].effect_flags = GetCardEffectFlags(card);
    }
    if (save->cards[i].count + count <= 254) save->cards[i].count = (u8)(save->cards[i].count + count);
    else save->cards[i].count = 254;
}
