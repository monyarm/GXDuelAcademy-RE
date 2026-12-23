#include "global.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"
#include "game/link_duel.h"

/* sends the numbers of the player's cards */
void SendPlayerMonsterZones(s32 player) {
    s32 i;

    if (!SysState.unk_208_3) return;
    DuelEngine.packet.command = 0xF021;
    DuelEngine.packet.arg = Duelist[player].slots_used | (u8)player << 8;
    for (i = 0; i < Duelist[player].slots_used; i++)
        DuelEngine.packet.data[i] = Duelist[player].cards[i].card;
    EnqueueDuelPacket(&DuelEngine.packet, (Duelist[player].slots_used + 2) * 2);
    DuelEngine.send_monsters = 0;
}
