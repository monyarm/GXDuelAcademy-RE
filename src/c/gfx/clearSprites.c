#include "global.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
void F_080E2BF4(void);

/* clears the sprites' palettes and tiles, and takes the OAM copy to use unless it is NULL */
void ClearSprites(void *oam) {
    s32 mode = REG_DISPCNT;

    CallsFastClearMemory(&OBJ_PLTT, sizeof(OBJ_PLTT));
    switch (FIELD(mode, 0, 3)) {
        case 0:
        case 1:
        case 2:
            CallsFastClearMemory(&OBJ_VRAM, sizeof(OBJ_VRAM));
            break;
        case 3: /* the bitmap modes use the first half */
        case 4:
            CallsFastClearMemory(&OBJ_VRAM[sizeof(OBJ_VRAM) / 2], sizeof(OBJ_VRAM) / 2);
            break;
        case 5:
            CallsFastClearMemory(&OBJ_VRAM[sizeof(OBJ_VRAM) / 2], sizeof(OBJ_VRAM) / 2);
            break;
    }
    if (oam != NULL) SysState.obj_affine = oam;
    F_080E2BF4();
}
