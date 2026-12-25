#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/Duelist.h"

void DrawListPrompt(u32 prompt);

static inline u32 ListedLocation(struct CardListHalf *list, u16 entry) {
    return list->entries[entry].location;
}

/* shows the name of the pile that `entry` lies in, unless the last one shown is the same */
void UpdateListPrompt(u16 entry) {
    struct CardListHalf *list = &CardListData.lists[0];

    if (CardListParams.prompt_shown || Duelist[LOCATION_PLAYER(list->entries[list->chosen].location)]
                                               .cards[LOCATION_SLOT(ListedLocation(list, list->chosen))]
                                               .zone != LOCATION_CARD(ListedLocation(list, entry)).zone)
        DrawListPrompt(0);
}
