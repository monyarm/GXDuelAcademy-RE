#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/save.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

extern const u8 sprites_field_hands[];
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* the back of a hand that appears; 1 at the end */
s32 ShowHandLayout0(s32 player) {
    if (DuelState.screen_step == 0) PlaySfx(10);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x4000,
                          sprites_field_hands + (player * 4 + 36) * 512 + (DuelState.screen_step >> 3) * 128,
                          4, 4, 16);
    AddOamEntry(SCREEN_POSITION(104, 80 - player * 64), OBJ_32x32, 512);
    DuelState.screen_step += SAVE_ANIMATION_SPEED + 1;
    if (DuelState.screen_step > 31) return 1;
    return 0;
}
