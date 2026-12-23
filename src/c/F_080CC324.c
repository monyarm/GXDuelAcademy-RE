#include "global.h"
#include "structs/SaveData.h"

void F_080CC324(u32 n) {
    u32 i;

    for (i = 1; i < 26; i++) {
        if (i == n) SaveData.unk_4E9C[i].unk_0_1 = 0;
        else SaveData.unk_4E9C[i].unk_0_1 = 1;
    }
}
