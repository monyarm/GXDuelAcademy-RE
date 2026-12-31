#include "global.h"
#include "structs/AiSummon.h"
#include "structs/CardListData.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

/* AiSummon.location read as part of a halfword */
struct PlannedLocation
{
    u16 location:8;
};

extern struct AiSummon AiPlannedSummon;
s32 CountEffectCandidates(u32 player, enum CardId card, u32 list);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

#define ATTACK_OF(location) (s32) LOCATION_CARD(location).atk

/* the AI chooses from the candidates of a card's effect: it takes the first ones, so they are sorted by their ATK, with
   the one its planned summon needs in front */
s32 PickListCardForAi(u16 card, u32 list) {
    s32 count = CountEffectCandidates(1, card_number_to_id[card], list);
    s32 i;
    s32 swapped;

    if (count == 0) return 0;
    for (i = 0; i < count; i++)
        LoadDataInWordChuncks(&DuelState.chosen[i], &CardListData.lists[0].entries[i],
                              sizeof(struct CardListEntry));
    do {
        swapped = 0;
        for (i = 0; i < count - 1; i++) {
            s32 attack = ATTACK_OF(DuelState.chosen[i].location);

            if (attack < ATTACK_OF(DuelState.chosen[i + 1].location)) {
                u8 location = DuelState.chosen[i].location;
                DuelState.chosen[i].location = DuelState.chosen[i + 1].location;
                DuelState.chosen[i + 1].location = location;
                swapped = 1;
            }
        }
    } while (swapped);
    for (i = 0; i < count; i++) {
        struct DuelState *state = &DuelState;
        struct PlannedLocation *planned = (struct PlannedLocation *)&AiPlannedSummon.location;
        if (state->chosen[i].location == planned->location && i != 0) {
            struct CardListEntry entry;
            LoadDataInWordChuncks(&entry, &state->chosen[0], sizeof(entry));
            LoadDataInWordChuncks(&state->chosen[0], &state->chosen[i], sizeof(entry));
            LoadDataInWordChuncks(&state->chosen[i], &entry, sizeof(entry));
        }
    }
    return 1;
}
