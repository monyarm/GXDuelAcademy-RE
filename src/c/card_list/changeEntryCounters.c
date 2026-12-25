#include "global.h"
#include "audio_ids.h"
#include "strings/debug_strings.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "game/gfx.h"

extern const char dummy_text[];
void DebugPrintf(const char *format, ...);
void JustReturnsToo(void);
void DrawEntryCounters(u32 index);
void DrawChoicesLeft(void);

/* puts a Spell Counter more or fewer on the card of an entry, of those there are to share out; 1 when it could */
s32 ChangeEntryCounters(u16 index, u16 more) {
    struct CardListEntry *entry = &CardListData.lists[0].entries[index];
    s32 step = 1;
    s32 counters, moved;
    const char *error;

    if (!more) step = -1;
    counters = LOCATION_CARD(entry->location).spell_counters;
    if (CardListParams.purpose == LIST_REMOVE_COUNTERS) {
        step = -step;
        moved = CardListParams.counters[index] + step;
        counters -= moved;
    } else if (CardListParams.purpose == LIST_ADD_COUNTERS) {
        moved = CardListParams.counters[index] + step;
        counters += moved;
    } else {
        return 0;
    }
    if ((CardListParams.required_count >= CardListParams.chosen_count
             ? CardListParams.required_count - CardListParams.chosen_count
             : 0) < step) {
        error = dummy_text;
        goto refuse;
    }
    if (moved < 0) {
        error = str_scc_num_is_orign_n;
        goto refuse;
    }
    if (counters < 0) {
        error = str_scc_num_is_zero_n;
    refuse:
        DebugPrintf(error);
        JustReturnsToo();
        PlaySfx(SOUND_ERROR);
        return 0;
    }
    CardListParams.counters[index] += step;
    if (step >= 0) CardListParams.chosen_count++;
    else CardListParams.chosen_count--;
    DrawEntryCounters(index);
    DrawChoicesLeft();
    PlaySfx(SOUND_CURSOR);
    return 1;
}
