#ifndef GAME_LINK_DUEL_H
#define GAME_LINK_DUEL_H

#include "game/duel.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 EnqueueDuelPacket(void *packet, u32 size);

/* a card's location as the other side sees it: there its player is the opponent */
#define LOCATION_FOR_OTHER_SIDE(location) (LOCATION_SLOT(location) | (0x80 & ~((location) & 0x80)))

/* sends the card locations of a player's pile to the other side of a link duel */
#define DEFINE_SEND_PILE(name, send_command, count, pile, pending)              \
    void name(s32 player) {                                                     \
        s32 i;                                                                  \
                                                                                \
        if (!SysState.duel_linked) return;                                      \
        DuelEngine.packet.command = send_command;                               \
        DuelEngine.packet.arg = Duelist[player].count | (u8)player << 8;        \
        for (i = 0; i < Duelist[player].count; i++) {                           \
            u32 location = Duelist[player].pile[i];                             \
            DuelEngine.packet.data[i] = LOCATION_FOR_OTHER_SIDE(location);      \
        }                                                                       \
        EnqueueDuelPacket(&DuelEngine.packet, (Duelist[player].count + 2) * 2); \
        DuelEngine.pending = 0;                                                 \
    }

/* sends the card numbers of a saved deck, of the one in use for a number above 19 */
#define DEFINE_SEND_DECK(name, send_command, count, saved)                           \
    void name(s32 deck) {                                                            \
        s32 i;                                                                       \
                                                                                     \
        if (!SysState.duel_linked) return;                                           \
        if (deck > 19) deck = SAVE_DECK;                                             \
        DuelEngine.packet.command = send_command;                                    \
        DuelEngine.packet.arg = SaveData.decks[deck].count | (u8)deck << 8;          \
        for (i = 0; i < SaveData.decks[deck].count; i++)                             \
            DuelEngine.packet.data[i] = SaveData.saved[deck][i];                     \
        EnqueueDuelPacket(&DuelEngine.packet, (SaveData.decks[deck].count + 2) * 2); \
    }

#endif
