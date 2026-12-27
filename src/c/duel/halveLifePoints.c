#include "global.h"

s32 __divsi3(s32 a0, s32 a1);

s32 HalveLifePoints(s32 life_points) {
    life_points = life_points * 5 + 4;
    return __divsi3(life_points, 10);
}
