#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

extern const u8 sprites_field_hands_a[];
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* a player's hand moves for 32 frames; returns 1 at the end */
s32 ShowHandLayout1(s32 player) {
    if (DuelState.screen_step == 0) PlaySfx(SOUND_SFX_10);
    F_080E3DA8((u8 *)&OBJ_VRAM + 0x4000,
               sprites_field_hands_a + (player * 3 + 17) * 512 + (DuelState.screen_step >> 3) * 128, 4, 4,
               16);
    AddOamEntry(SCREEN_POSITION(120, 96 - player * 80), OBJ_32x32, OBJ_TILE(0x200, 0, 0));
    DuelState.screen_step += SAVE_ANIMATION_SPEED + 1;
    if (DuelState.screen_step >= 32) return 1;
    return 0;
}
