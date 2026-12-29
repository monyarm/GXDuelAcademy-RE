#include "global.h"
#include "structs/CardStats.h"
#include "game/card.h"
#include "structs/DeckStats.h"
#include "structs/Duelist.h"

void FastClearMemory(void *at, u32 size);

static inline u16 Atk(u32 stats) {
    return CARD_STATS_ATK(stats) * 10;
}

/* counts the cards of a player's deck by kind, with the highest and the average ATK and DEF of its monsters */
void GetDeckStats(s32 player, struct DeckStats *deck) {
    s32 i, monsters;

    FastClearMemory(deck, sizeof(*deck));
    for (i = 0; i < Duelist[player].slots_used; i++) {
        s32 card = Duelist[player].cards[i].card;
        s32 stats = card_stats[card];
        s32 atk = Atk(stats);
        s32 def = CARD_STATS_DEF(stats) * 10;

        switch (CARD_STATS_RACE(stats)) {
            case TYPE_SPELL:
                deck->spells++;
                break;
            case TYPE_TRAP:
                deck->traps++;
                break;
            default:
                switch ((s32)CARD_STATS_LEVEL(stats)) {
                    case 0:
                    case 1:
                    case 2:
                    case 3:
                    case 4:
                        if (deck->low_max_atk < atk) deck->low_max_atk = atk;
                        if (deck->low_max_def < def) deck->low_max_def = def;
                        deck->low_monsters++;
                        if (atk > 1500) deck->strong_monsters++;
                        break;
                    case 5:
                    case 6:
                        deck->one_tribute_monsters++;
                        break;
                    default:
                        deck->two_tribute_monsters++;
                        break;
                }
                if (deck->max_atk < atk) deck->max_atk = atk;
                if (deck->max_def < def) deck->max_def = def;
                deck->average_atk += atk;
                deck->average_def += def;
                break;
        }
    }
    monsters = deck->low_monsters + deck->one_tribute_monsters + deck->two_tribute_monsters;
    if (monsters > 0) {
        deck->average_atk /= monsters;
        deck->average_def /= monsters;
    }
}
