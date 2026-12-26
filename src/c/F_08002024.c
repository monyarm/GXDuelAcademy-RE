#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void F_08002024(u16 layer, u32 position) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *l;

    if (layers == NULL || layer >= layers->count) return;
    l = &layers->layers[layer];
    if (!l->in_use) return;
    l->x = position;
    l->y = position >> 16;
}

/* trailing unnamed return stubs in the same object */
asm(".hword 0x4770\n.hword 0x0000\n.hword 0x4770\n.hword 0x0000\n.hword 0x4770\n.hword 0x0000");
asm(".hword 0x2001\n.hword 0x4770\n.hword 0x2001\n.hword 0x4770\n.hword 0x2001\n.hword 0x4770\n.hword "
    "0x2001\n.hword 0x4770");
asm(".hword 0x2000\n.hword 0x4770\n.hword 0x2001\n.hword 0x4770\n.hword 0x2001\n.hword 0x4770\n.hword "
    "0x2001\n.hword 0x4770\n.hword 0x2001\n.hword 0x4770");
