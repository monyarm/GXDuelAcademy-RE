#include "global.h"
#include "structs/SysState.h"

void CopyByDma(void *dst, const void *src, u32 size);
void HideOamEntries(s32 from, s32 to);

void UploadOam(void) {
    if (SysState.gfx_flags & GFX_SPRITES) {
        CopyByDma((void *)&OAM, OAM_BUFFER, sizeof(OAM_BUFFER->entries));
        HideOamEntries(0, OAM_ENTRIES);
        OAM_BUFFER->affine_count = 0;
        OAM_BUFFER->count = 0;
    }
}
