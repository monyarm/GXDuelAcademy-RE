#include "global.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"
#include "game/link_duel.h"

void SendPlayerMonsterZones(s32 player) {
    s32 i;

    if (!SysState.duel_linked) return;
    DuelEngine.packet.command = DUEL_COMMAND_MONSTERS;
    DuelEngine.packet.arg = HALFWORD(Duelist[player].slots_used, (u8)player);
    for (i = 0; i < Duelist[player].slots_used; i++)
        DuelEngine.packet.data[i] = Duelist[player].cards[i].card;
    EnqueueDuelPacket(&DuelEngine.packet, (Duelist[player].slots_used + 2) * 2);
    DuelEngine.monsters_delivered = 0;
}
