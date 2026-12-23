#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

extern const char str_d_duelmagic_c[];
extern const char str_d_duelmagic_c_1[];
void AgbAssert(const char *file, u32 line, const char *expression, u32 stop);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* puts the effects waiting in unk_548 in the order of a list of the cards' locations, the last first */
void F_08023078(const u8 *locations, s32 count) {
    s32 i, j;

    for (i = 0; i < count; i++) {
        u32 location = locations[count - i - 1];

        if (location != EffectContext.unk_548[i].location) {
            struct CardEffectArgs copy;
            s32 found = -1;

            for (j = i + 1; j < count && found == -1; j++) {
                if (EffectContext.unk_548[j].location == location) found = j;
            }
            if (j == -1) AgbAssert(str_d_duelmagic_c, 42, str_d_duelmagic_c_1, 0);
            LoadDataInWordChuncks(&copy, &EffectContext.unk_548[i], sizeof(copy));
            LoadDataInWordChuncks(&EffectContext.unk_548[i], &EffectContext.unk_548[found], sizeof(copy));
            LoadDataInWordChuncks(&EffectContext.unk_548[found], &copy, sizeof(copy));
        }
    }
}
