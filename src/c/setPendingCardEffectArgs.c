#include "global.h"
#include "structs/CardEffectArgs.h"

void FastClearMemory(void *dst, s32 size);
void LoadDataInWordChuncks(void *dst, const void *src, s32 size);

extern struct CardEffectArgs UnkRam_0202048C[2];

/* NULL for none; without the first there is no second */
void SetPendingCardEffectArgs(const struct CardEffectArgs *first, const struct CardEffectArgs *second) {
    if (first == NULL) {
        FastClearMemory(&UnkRam_0202048C[0], sizeof(struct CardEffectArgs));
        FastClearMemory(&UnkRam_0202048C[1], sizeof(struct CardEffectArgs));
    } else {
        LoadDataInWordChuncks(&UnkRam_0202048C[0], first, sizeof(struct CardEffectArgs));
        if (second == NULL) {
            FastClearMemory(&UnkRam_0202048C[1], sizeof(struct CardEffectArgs));
        } else {
            LoadDataInWordChuncks(&UnkRam_0202048C[1], second, sizeof(struct CardEffectArgs));
        }
    }
}
