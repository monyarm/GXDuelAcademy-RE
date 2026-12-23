#include "global.h"
#include "game/card_list.h"

void F_080AC0F4(u16 row) {
    if (!CardListQueue.unk_0_1) {
        AddOamEntry((row << 20) + (128 << 14), 129 << 7, 187 << 5);
        AddOamEntry(32 | (row << 20) + (128 << 14), 129 << 7, 5985);
        AddOamEntry((row << 20) + (128 << 14) | 64, 64, 5988);
    }
}
