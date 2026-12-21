#include "global.h"
extern u16 ai_group_magnet_warriors[];
s32 F_0806FA18(s32 a0) {
    if (a0 <= 2) return ai_group_magnet_warriors[a0];
    return 0;
}
