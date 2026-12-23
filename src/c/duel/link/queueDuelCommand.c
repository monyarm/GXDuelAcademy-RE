#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

u16 EnqueueDuelPacket(void *packet, u32 size);

/* sends a command with `size` bytes of data to the other GBA in a link duel */
u32 QueueDuelCommand(u16 command, const void *data, s32 size) {
    u16 packet[128];

    if (!SysState.unk_208_3) return 0;
    packet[0] = command;
    if (size > 0) LoadDataInWordChuncks(packet + 1, data, size);
    return EnqueueDuelPacket(packet, size + 2);
}
