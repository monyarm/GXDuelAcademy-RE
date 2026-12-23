#include "global.h"
#include "structs/MapMenu.h"
#include "structs/CardStats.h"
#include "structs/SaveData.h"

struct BanlistEntry
{
    u16 card;
    u16 copies[3]; /* by banlist */
};
extern const struct BanlistEntry banlist[];
extern const u16 card_number_to_id[];

/* how many copies of a card the banlist in use allows, by binary search; 0 when it does not list it */
u32 GetCardLimit(u16 card) {
    s32 id = card_number_to_id[card];
    s32 low = 0;
    s32 high = 62;
    u32 list = SaveData.banlist;

    while (1) {
        s32 middle = (low + high) / 2;

        if (banlist[middle].card == id) return banlist[middle].copies[list];
        if (banlist[low].card == id) return banlist[low].copies[list];
        if (banlist[high].card == id) return banlist[high].copies[list];
        if (low == high) return 0;
        if (id > banlist[middle].card) low = middle;
        if (id < banlist[middle].card) high = middle;
        if ((low + high) / 2 == middle) low = high;
    }
}
