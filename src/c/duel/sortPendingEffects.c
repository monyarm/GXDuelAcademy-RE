#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

extern const char str_d_duelmagic_c[];
extern const char str_j_is_not_minus_1[];
void AgbAssert(const char *file, u32 line, const char *expression, u32 stop);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* puts the effects waiting in pending in the order of a list of the cards' locations, the last first */
void SortPendingEffects(const u8 *locations, s32 count) {
    s32 i, j;

    for (i = 0; i < count; i++) {
        u32 location = locations[count - i - 1];

        if (location != EffectContext.pending[i].location) {
            struct CardEffectArgs copy;
            s32 found = -1;

            for (j = i + 1; j < count && found == -1; j++) {
                if (EffectContext.pending[j].location == location) found = j;
            }
            if (j == -1) AgbAssert(str_d_duelmagic_c, 42, str_j_is_not_minus_1, 0);
            LoadDataInWordChuncks(&copy, &EffectContext.pending[i], sizeof(copy));
            LoadDataInWordChuncks(&EffectContext.pending[i], &EffectContext.pending[found], sizeof(copy));
            LoadDataInWordChuncks(&EffectContext.pending[found], &copy, sizeof(copy));
        }
    }
}
