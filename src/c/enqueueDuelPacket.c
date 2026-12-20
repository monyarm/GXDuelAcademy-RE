#include "global.h"

s32 EnqueueDuelCommand(void *packet, u32 len);

s32 EnqueueDuelPacket(void *packet, u32 len) {
    return (u16)EnqueueDuelCommand(packet, len);
}
