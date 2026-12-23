#include "global.h"
#include "structs/MapMenu.h"
#include "structs/DeckPool.h"
#include "structs/Duelist.h"
#include "structs/Unk19EE0.h"

void F_08099BD0(u32 player);
u32 F_08025664(u32 seconds);
u16 CardIdToNumber(u16 id);
void F_0800F9DC(u32 player, u16 card);
void F_08010270(u32 player);
void FastClearMemory(void *dst, u32 size);
extern struct
{
    u8 unk_0[6];
    u8 unk_6_0:4;
    u8 unk_6_4:2;
    u8 unk_6_6:2;
} UnkRam_02020C88;
extern struct
{
    u32 script;
    u16 deck;
    u8 unk_6[6];
} UnkRam_0200A220;

/* sets up a duel with a story deck: Life Points, time limit and the cards of both sides */
void SetUpCharacterDuel(s32 number) {
    const struct Deck *deck = deck_char_table[number].deck;
    const struct DeckCard *cards = deck->cards;
    s32 i;

    for (i = 0; i < 2; i++) {
        UnkRam_02019EE0.shown_life_points[i] = deck->life_points[i];
        Duelist[i].life_points = deck->life_points[i];
        F_08099BD0(i);
    }
    UnkRam_02020C88.unk_6_4 = 1;
    F_08025664(deck->time_limit);
    for (i = 0; i < deck->card_count; i++) {
        u32 player = cards[i].player;

        F_0800F9DC(player, CardIdToNumber(cards[i].ordinal));
    }
    F_08010270(0);
    F_08010270(1);
    FastClearMemory(&UnkRam_0200A220, sizeof(UnkRam_0200A220));
    UnkRam_0200A220.deck = number;
    UnkRam_0200A220.script = deck_char_table[number].script;
}
