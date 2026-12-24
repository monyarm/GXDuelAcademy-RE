#include "global.h"
#include "structs/DeckStats.h"
#include "structs/Duelist.h"

s32 PickRandomMonster(s32 level, s32 atk, s32 def);
void AddDuelCard(u32 player, u16 card);

/* fills a player's deck up to 40 cards with random monsters: of six, one of level 7 or 8, two of level 5 or 6
   and three of level 4 or less, each kind with about the ATK and DEF given in stats */
void FillDeckWithRandomMonsters(s32 player, const struct DeckStats *stats) {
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
                    AddDuelCard(player, PickRandomMonster(4, stats->average_atk, stats->average_def));
                    break;
                case 1:
                    AddDuelCard(player, PickRandomMonster(6, stats->low_max_atk, stats->low_max_def));
                    break;
                case 0:
                    AddDuelCard(player, PickRandomMonster(8, stats->max_atk, stats->max_def));
                    break;
            }
        }
    }
}
