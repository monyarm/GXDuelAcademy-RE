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
    DUEL_COMMAND_NONE = 0xF000, /* a sign of life */
    DUEL_COMMAND_READY = 0xF001,
    DUEL_COMMAND_TURN_FINISHED = 0xF002,
    DUEL_COMMAND_DUEL_RESULT = 0xF003,
    DUEL_COMMAND_TIMER = 0xF004,       /* player, seconds */
    DUEL_COMMAND_UNUSED_F005 = 0xF005, /* never sent */
    DUEL_COMMAND_PAUSE_PHASE = 0xF006, /* never sent, as is the next one */
    DUEL_COMMAND_RESUME_PHASE = 0xF007,
    DUEL_COMMAND_REFRESH_STATS = 0xF008,
    DUEL_COMMAND_STATS_REFRESHED = 0xF009,
    DUEL_COMMAND_SIDE_DECK_OPENED = 0xF00A,
    DUEL_COMMAND_SIDE_DECK_DONE = 0xF00B,
    /* asks for a pile, in the order of the piles below */
    DUEL_COMMAND_ASK_MONSTERS = 0xF011,
    DUEL_COMMAND_ASK_HAND,
    DUEL_COMMAND_ASK_DECK,
    DUEL_COMMAND_ASK_GRAVEYARD,
    DUEL_COMMAND_ASK_FUSION_DECK,
    DUEL_COMMAND_ASK_REMOVED,
    /* a pile: player and number of cards, the cards */
    DUEL_COMMAND_MONSTERS = 0xF021,
    DUEL_COMMAND_HAND,
    DUEL_COMMAND_DECK,
    DUEL_COMMAND_GRAVEYARD,
    DUEL_COMMAND_FUSION_DECK,
    DUEL_COMMAND_REMOVED,
    /* a pile has arrived */
    DUEL_COMMAND_GOT_MONSTERS = 0xF031,
    DUEL_COMMAND_GOT_HAND,
    DUEL_COMMAND_GOT_DECK,
    DUEL_COMMAND_GOT_GRAVEYARD,
    DUEL_COMMAND_GOT_FUSION_DECK,
    DUEL_COMMAND_GOT_REMOVED,
    DUEL_COMMAND_CARD_FLAGS = 0xF03F, /* location, flags */
    DUEL_COMMAND_ACTION = 0xF041,
    DUEL_COMMAND_ACTION_RUNNING = 0xF042,
    DUEL_COMMAND_ACTION_DONE = 0xF043,
    DUEL_COMMAND_ASK_RESPONSE = 0xF051,
    DUEL_COMMAND_RESPONSE = 0xF053,
    DUEL_COMMAND_ASK_CHAIN_RESPONSE = 0xF054, /* to a card in a chain */
    DUEL_COMMAND_RESPONSE_DONE = 0xF055,
    DUEL_COMMAND_RESPONSE_CARD = 0xF056, /* location */
    DUEL_COMMAND_QUESTION = 0xF057,
    DUEL_COMMAND_ANSWER = 0xF058,
    DUEL_COMMAND_EFFECT_EVENT = 0xF059,
    DUEL_COMMAND_MONSTER_RECORD = 0xF05A,
    DUEL_COMMAND_MONSTER_RECORD_PENDING = 0xF05B,
    DUEL_COMMAND_CHAIN_LENGTH = 0xF061,
    DUEL_COMMAND_CHAIN_LINK = 0xF062, /* its number, the link */
    DUEL_COMMAND_SHOW_CHAIN = 0xF063,
    DUEL_COMMAND_SHOW_RESOLVING_CHAIN = 0xF064,
    DUEL_COMMAND_CHAIN_SHOWN = 0xF065,
    /* the steps of a card effect that its owner's GBA runs, and their results */
    DUEL_COMMAND_RESOLVE_EFFECT = 0xF071,
    DUEL_COMMAND_EFFECT_EVENT_AT_LOCATION = 0xF072,
    DUEL_COMMAND_EFFECT_RESOLVED = 0xF073,
    DUEL_COMMAND_SELECT_TARGETS = 0xF081,
    DUEL_COMMAND_TARGETS_SELECTED = 0xF082,
    DUEL_COMMAND_PAY_COST = 0xF091,
    DUEL_COMMAND_COST_PAID = 0xF092,
    DUEL_COMMAND_TARGET_REQUEST = 0xF0A1,
    DUEL_COMMAND_TARGET_ANSWERS = 0xF0A2,
    DUEL_COMMAND_TRIGGER = 0xF0B1, /* never sent */
    DUEL_COMMAND_LINK_LOST = 0xE700,
    DUEL_COMMAND_UNUSED_375 = 0x375, /* never sent, does nothing, as does the next one */
    DUEL_COMMAND_UNUSED_678 = 0x678,
    /* asks for a saved deck, in the order of the decks below: its number */
    DUEL_COMMAND_ASK_SAVED_MAIN_DECK = 0xFE01,
    DUEL_COMMAND_ASK_SAVED_SIDE_DECK,
    DUEL_COMMAND_ASK_SAVED_FUSION_DECK,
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
        DuelEngine.pile##_delivered = 0;                                                           \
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
