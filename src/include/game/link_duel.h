#ifndef GAME_LINK_DUEL_H
#define GAME_LINK_DUEL_H

#include "game/duel.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 EnqueueDuelPacket(void *packet, u32 size);

/* what a packet of a link duel is about: its first halfword */
enum DuelCommand
{
    DUEL_COMMAND_MONSTERS = 0xF021,
    DUEL_COMMAND_HAND,
    DUEL_COMMAND_DECK,
    DUEL_COMMAND_GRAVEYARD,
    DUEL_COMMAND_FUSION_DECK,
    DUEL_COMMAND_REMOVED,
    DUEL_COMMAND_SAVED_MAIN_DECK = 0xFE04,
    DUEL_COMMAND_SAVED_SIDE_DECK,
    DUEL_COMMAND_SAVED_FUSION_DECK
};

/* sends the locations of a pile's cards, as the other side sees them: there the player is the opponent */
#define DEFINE_SEND_PILE(name, send_command, pile)                                                 \
    static inline s32 PileCount(s32 player) {                                                      \
        return Duelist[player].pile##_count;                                                       \
    }                                                                                              \
                                                                                                   \
    void name(s32 player) {                                                                        \
        s32 i;                                                                                     \
                                                                                                   \
        if (!SysState.duel_linked) return;                                                         \
        DuelEngine.packet.command = send_command;                                                  \
        DuelEngine.packet.arg = HALFWORD(PileCount(player), (u8)player);                           \
        for (i = 0; i < PileCount(player); i++) {                                                  \
            u16 location;                                                                          \
                                                                                                   \
            DuelEngine.packet.data[i] = LOCATION_SLOT(location = Duelist[player].pile[i]) |        \
                                        (~(location & LOCATION_PLAYER_BIT) & LOCATION_PLAYER_BIT); \
        }                                                                                          \
        EnqueueDuelPacket(&DuelEngine.packet, (PileCount(player) + 2) * 2);                        \
        DuelEngine.send_##pile = 0;                                                                \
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
