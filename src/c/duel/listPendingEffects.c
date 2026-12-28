#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* fills order_locations with the cards of the waiting effects, one effect of each, the player's cards first */
void ListPendingEffects(void) {
    s32 i, j, k;
    s32 swapped;

    for (i = 0; i < EffectContext.pending_count;) {
        s32 single = 1;

        for (j = i + 1; j < EffectContext.pending_count; j++) {
            if (EffectContext.pending[j].location == EffectContext.pending[i].location) {
                for (k = j; k < EffectContext.pending_count; k++)
                    LoadDataInWordChuncks(&EffectContext.pending[k], &EffectContext.pending[k + 1],
                                          sizeof(struct CardEffectArgs));
                EffectContext.pending_count--;
                EffectContext.chain.initial_length--;
                single = 0;
            }
        }
        if (single) i++;
    }
    EffectContext.order_counts[0] = 0;
    EffectContext.order_counts[1] = 0;
    EffectContext.order_count = EffectContext.pending_count;
    for (i = 0; i < EffectContext.order_count; i++) {
        EffectContext.order_locations[i] = EffectContext.pending[i].location;
        EffectContext.order_counts[LOCATION_PLAYER(LOCATION_CARD(EffectContext.order_locations[i]).zone)]++;
    }
    do {
        swapped = 0;
        for (i = 0; i < EffectContext.order_count - 1; i++) {
            if ((LOCATION_CARD(EffectContext.order_locations[i]).zone & LOCATION_PLAYER_BIT) >
                (LOCATION_CARD(EffectContext.order_locations[i + 1]).zone & LOCATION_PLAYER_BIT)) {
                u8 old = EffectContext.order_locations[i];

                EffectContext.order_locations[i] = EffectContext.order_locations[i + 1];
                EffectContext.order_locations[i + 1] = old;
                swapped = 1;
                i = 0;
            }
        }
    } while (swapped);
}
