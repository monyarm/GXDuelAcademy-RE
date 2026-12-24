#include "global.h"
#include "structs/SysState.h"

u16 EnqueueDuelPacket(void *packet, u32 size);

u32 QueueDuelCommandThreeArgs(u16 command, u16 a, u16 b, u16 c) {
    u16 packet[4];
    u32 result;

    if (SysState.duel_linked) {
        packet[0] = command;
        packet[1] = a;
        packet[2] = b;
        packet[3] = c;
        result = EnqueueDuelPacket(packet, 8);
    } else result = 0;
    return result;
}
