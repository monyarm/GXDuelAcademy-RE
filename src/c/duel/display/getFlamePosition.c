#include "global.h"

s32 GetFlamePosition(u32 index) {
    return GetCirclePosition(-56, 0, index + 1);
}
