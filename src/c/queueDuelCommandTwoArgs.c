#include "global.h"
#include "structs/SysState.h"

u16 EnqueueDuelPacket(void *packet, u32 size);

u32 QueueDuelCommandTwoArgs(u16 command, u16 a, u16 b) {
    u16 packet[4];
    u32 result;

    if (SysState.duel_linked) {
        packet[0] = command;
        packet[1] = a;
        packet[2] = b;
        result = EnqueueDuelPacket(packet, 6);
    } else result = 0;
    return result;
}
