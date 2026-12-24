#include "global.h"
#include "structs/SysState.h"

u16 EnqueueDuelPacket(void *packet, u32 size);

u32 QueueDuelCommandOneArg(u16 command, u16 a) {
    u16 packet[2];
    u32 result;

    if (SysState.duel_linked) {
        packet[0] = command;
        packet[1] = a;
        result = EnqueueDuelPacket(packet, 4);
    } else result = 0;
    return result;
}
