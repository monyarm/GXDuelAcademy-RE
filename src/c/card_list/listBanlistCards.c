#include "global.h"
#include "structs/SaveData.h"
#include "structs/CardListData.h"
#include "game/save.h"

struct BanlistEntry
{
    u16 card;
    u16 copies[3]; /* by banlist */
};
const struct BanlistEntry *GetBanlistEntry(u16 index);
u16 CardIdToNumber(u16 id);
u16 CountCardInMainDeck(u32 deck, u32 card);
u16 CountCardInSideDeck(u32 deck, u32 card);

/* lists the cards of the banlist in use, sorted by how many copies it allows */
void ListBanlistCards(void) {
    struct CardListHalf *list = &CardListData.unk_0[0];
    u16 count = 0;
    s32 banlist = SaveData.banlist;
    const struct BanlistEntry *entry;
    s32 i;

    for (i = 0; (entry = GetBanlistEntry(i)) != NULL; i++) {
        u16 number = CardIdToNumber(entry->card);
        u32 copies = entry->copies[banlist];

        if (copies && number) {
            struct CardListEntry *listed = &list->entries[count];
            u16 row = copies - 1;
            u16 in_deck;

            listed->card = number;
            listed->unk_0_19 = row;
            list->unk_12E8[row][list->unk_12C0[row]++] = count;
            in_deck = CountCardInMainDeck(SAVE_DECK, number);
            in_deck += CountCardInSideDeck(SAVE_DECK, number);
            listed->location = in_deck;
            count++;
        }
    }
    list->count = count;
}
