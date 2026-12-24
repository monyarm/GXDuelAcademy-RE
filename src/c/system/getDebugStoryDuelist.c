#include "global.h"

extern u8 duel_id_pair_index[];
extern u8 duel_id_pairs[];
extern u8 debug_story_duels[];

s32 GetDebugStoryDuelist(s32 arg0) {
    u8 *b2 = duel_id_pairs;
    u8 *b1 = duel_id_pair_index;
    u8 *b0 = debug_story_duels;
    u16 a = *(u16 *)(b0 + arg0 * 0x204);
    u16 b = *(u16 *)(b1 + a * 2);
    u16 c = *(u16 *)(b2 + b * 2);
    return 0xFFF & c;
}
