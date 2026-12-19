#include "global.h"

extern u8 duel_id_pair_index[];
extern u8 duel_id_pairs[];
extern u8 debug_story_duels[];

void AddOamEntry(s32, s32, u8);

void F_080E7998(s32 arg0, s32 arg1, u8 *arg2) {
    while (*arg2 != 0) {
        s32 v = (arg1 << 16) | arg0;
        u8 c = *arg2++;
        AddOamEntry(v, 0, c);
        arg0 += 8;
    }
}

s32 F_080E75A8(s32 arg0);
