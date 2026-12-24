#include "global.h"
#include "structs/SysState.h"

u16 EnqueueDuelPacket(void *packet, u32 size);

u32 QueueDuelCommandNoArgs(u16 command) {
    u16 packet[2];

    packet[0] = command;
    return SysState.duel_linked ? EnqueueDuelPacket(packet, 2) : 0;
}
