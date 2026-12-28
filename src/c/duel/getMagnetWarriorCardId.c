#include "global.h"
extern u16 ai_group_magnet_warriors[];
s32 GetMagnetWarriorCardId(s32 index) {
    if (index <= 2) return ai_group_magnet_warriors[index];
    return 0;
}
