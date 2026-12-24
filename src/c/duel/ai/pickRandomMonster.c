#include "global.h"
#include "structs/CardStats.h"
#include "game/card.h"
#include "gba/syscall.h"

s32 Random(void);

/* a random monster without an effect, of a Level up to `level`, whose ATK is near one of two values */
u16 PickRandomMonster(s32 level, s32 atk, s32 def) {
    if (atk <= 999) atk = 1000;
    if (def <= 999) atk = 1000; /* the original's slip: not def */
    for (;;) {
        u16 card = Random() % card_total_number + 1;
        u32 stats = card_stats[card];
        s32 value, same, max_atk, max_def, min_atk, min_def;

        if (CARD_STATS_RACE(stats) > 20) continue;
        if (CARD_STATS_CATEGORY(stats) != 0) continue;
        if ((s32)CARD_STATS_LEVEL(stats) > level) continue;
        value = CARD_STATS_ATK(stats) * 10;
        same = value;
        max_atk = atk * 10 / 9;
        max_def = def * 10 / 9;
        min_atk = atk * 3 / 5;
        min_def = def * 3 / 5;
        if (min_atk <= value && value <= max_atk && min_def <= value && value <= max_def) return card;
        if (Random() & 1) {
            if (min_def <= value && value <= max_def) return card;
            if (min_atk > same || same > max_atk) continue;
        } else {
            if (min_atk <= same && same <= max_atk) return card;
            if (min_def > value || value > max_def) continue;
        }
        return card;
    }
}
