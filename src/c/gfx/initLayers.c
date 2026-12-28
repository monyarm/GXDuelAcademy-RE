#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);

void InitLayers(struct LayerManager *manager, u32 count, u16 flags) {
    u32 min;

    SysState.layers = manager;
    CallsFastClearMemory(manager, sizeof(*manager));
    min = 1;
    if (count < min) count = min;
    if (count > 2) count = 2;
    manager->count = count;
    manager->flags = flags;
    manager->anim_speed = 16;
}
