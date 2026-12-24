#include "global.h"
#include "flags.h"
#include "structs/SaveData.h"
#include "game/event.h"

u32 GetDuelStatByType(u32 kind, u32 stat);

/* the text-pool id of what the character says */
u32 F_080CB1B8(u32 character) {
    u32 text = 0;

    if (SaveData.card_counts[8].unk_0_0 && SaveData.card_counts[8].count == 0 && character == 25 &&
        (u16)GetFlag(FLAG_SAW_HEROES_SCOLDED) == 0) {
        u32 duels = GetDuelStatByType(1, 1);

        if (duels > GetDuelStatByType(1, 6) >> 1) text = 0x255;
    }
    if (text == 0) {
        if (SaveData.rank <= 2u) text = 10;
        else if (SaveData.rank <= 10u) text = 16;
        else text = 22;
    }
    return text;
}
