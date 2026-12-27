#include "global.h"

s32 DecodeCardPassword(u32 key, u32 index) {
    return key ^ RandomFromSeed(index, index);
}
