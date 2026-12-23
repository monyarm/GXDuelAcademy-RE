#include "global.h"
#include "structs/Duelist.h"

s32 PickRandomMonster(s32 level, s32 atk, s32 def);
void F_0800F9DC(u32 player, u16 card);

/* fills a player's deck up to 40 cards with random monsters: of six, one of level 7 or 8, two of level 5 or 6
   and three of level 4 or less, each kind with about the ATK and DEF given in stats */
void FillDeckWithRandomMonsters(s32 player, s32 *stats) {
    s32 counts[3];
    s32 left = 40 - Duelist[player].slots_used;
    s32 i;

    counts[0] = left * 10;
    counts[0] /= 60;
    counts[1] = left * 20;
    counts[1] /= 60;
    counts[2] = left - counts[0] - counts[1];
    for (i = 0; i < 3; i++) {
        for (; counts[i] > 0; counts[i]--) {
            if (Duelist[player].slots_used >= 40u) continue;
            switch (i) {
                case 2:
                    F_0800F9DC(player, PickRandomMonster(4, stats[10], stats[11]));
                    break;
                case 1:
                    F_0800F9DC(player, PickRandomMonster(6, stats[6], stats[7]));
                    break;
                case 0:
                    F_0800F9DC(player, PickRandomMonster(8, stats[8], stats[9]));
                    break;
            }
        }
    }
}
