#include "global.h"
#include "game/card_list_tiles.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"

void WriteNumberToMap(u16 *map, u32 number, u32 digits, u32 show_zeros);
void CopyCardListMaps(void);

/* the Spell Counters the card of an entry will have after those to add or to remove */
void DrawEntryCounters(u16 index) {
    struct CardListEntry *entry = &CardListData.lists[0].entries[index];
    u16 counters = LOCATION_CARD(entry->location).spell_counters;
    u16 *map;

    switch (CardListParams.purpose) {
        case LIST_REMOVE_COUNTERS:
            counters = counters - CardListParams.counters[index];
            break;
        case LIST_ADD_COUNTERS:
            counters = CardListParams.counters[index] + counters;
            break;
        default:
            return;
    }
    map = &CardListScreen.bg_maps[1][18][6];
    *map++ = MAP_TILE(LIST_TILE_SPELL_COUNTER, 13);
    if (counters < 100) {
        WriteNumberToMap(map, counters, 2, 0);
        map[2] = 0;
    } else {
        WriteNumberToMap(map, counters, 3, 0);
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
