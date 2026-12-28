#include "global.h"

extern u8 duel_id_pair_index[];
extern u8 duel_id_pairs[];
extern u8 debug_story_duels[];

s32 GetDebugStoryDuelist(s32 index) {
    u8 *pairs = duel_id_pairs;
    u8 *pair_index = duel_id_pair_index;
    u8 *story_duels = debug_story_duels;
    u16 duel = *(u16 *)(story_duels + index * 0x204);
    u16 pair = *(u16 *)(pair_index + duel * 2);
    u16 duelist = *(u16 *)(pairs + pair * 2);
    return 0xFFF & duelist;
}
