#include "global.h"

s32 EnqueueDuelCommand(void *packet, u32 len);

s32 F_08026E1C(void *packet, u32 len) {
    return (u16)EnqueueDuelCommand(packet, len);
}
