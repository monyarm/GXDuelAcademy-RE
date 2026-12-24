#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

void FastClearMemory(void *dst, s32 size);
void LoadDataInWordChuncks(void *dst, const void *src, s32 size);

/* NULL for none; without the first there is no second */
void SetPendingCardEffectArgs(const struct CardEffectArgs *first, const struct CardEffectArgs *second) {
    if (first == NULL) {
        FastClearMemory(&EffectContext.respond_to[0], sizeof(struct CardEffectArgs));
        FastClearMemory(&EffectContext.respond_to[1], sizeof(struct CardEffectArgs));
    } else {
        LoadDataInWordChuncks(&EffectContext.respond_to[0], first, sizeof(struct CardEffectArgs));
        if (second == NULL) {
            FastClearMemory(&EffectContext.respond_to[1], sizeof(struct CardEffectArgs));
        } else {
            LoadDataInWordChuncks(&EffectContext.respond_to[1], second, sizeof(struct CardEffectArgs));
        }
    }
}
