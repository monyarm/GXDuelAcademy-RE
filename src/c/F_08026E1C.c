#include "global.h"

s32 F_080DBF90(void *packet, u32 len);

s32 F_08026E1C(void *packet, u32 len) {
    return (u16)F_080DBF90(packet, len);
}
