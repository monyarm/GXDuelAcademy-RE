#include "global.h"

void FastClearMemory(void *dst, s32 size);
void LoadDataInWordChuncks(void *dst, void *src, s32 size);

extern u8 UnkRam_0202048C[];

void SetPendingCardEffectArgs(void *a0, void *a1) {
    if (a0 == NULL) {
        FastClearMemory(UnkRam_0202048C, 0x18);
        FastClearMemory(UnkRam_0202048C + 0x18, 0x18);
    } else {
        LoadDataInWordChuncks(UnkRam_0202048C, a0, 0x18);
        if (a1 == NULL) {
            FastClearMemory(UnkRam_0202048C + 0x18, 0x18);
        } else {
            LoadDataInWordChuncks(UnkRam_0202048C + 0x18, a1, 0x18);
        }
    }
}
