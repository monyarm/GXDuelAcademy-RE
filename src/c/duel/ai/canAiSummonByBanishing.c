#include "global.h"
#include "structs/AiSpecialCard.h"
#include "structs/Duelist.h"

s32 F_0806FD38(u16 card);
s32 FindFreeMonsterZone(u32 player, u32 skip);
s32 CanBanishFromGraveyard(u32 player);
u16 F_0806FDD0(u32 row, u32 n, u32 location);

/* whether the AI can Summon a card by banishing monsters of its Attributes from the Graveyard */
s32 CanAiSummonByBanishing(u32 player, u16 card) {
    s32 chosen[3];
    s32 row = F_0806FD38(card);
    s32 n, i, k;

    if (row == -1 || FindFreeMonsterZone(player, 0) == -1 || !CanBanishFromGraveyard(player)) return 0;
    for (n = 0; n < (u8)ai_special_bank[row].param_b; n++) {
        s32 found = -1;

        for (i = 0; i < Duelist[player].graveyard_count && found == -1; i++) {
            if (F_0806FDD0(row, n, Duelist[player].graveyard[i])) {
                found = Duelist[player].graveyard[i];
                for (k = 0; k < n; k++)
                    if (chosen[k] == found) found = -1;
            }
        }
        if (found == -1) return 0;
        chosen[n] = found;
    }
    return 1;
}
