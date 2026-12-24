#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/save.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

extern const u8 sprites_field_hands_c[];

/* the hand of a player that opens, in 32 steps; returns whether it is done */
u32 AnimateOpeningHand(u32 player) {
    if (DuelState.screen_step == 0) PlaySfx(SOUND_SFX_10);
    CopyTilesToObjColumns(
        (u8 *)&OBJ_VRAM + 0x4000,
        sprites_field_hands_c + (player * 3 + 17) * 512 + (DuelState.screen_step >> 3) * 128, 4, 4, 16);
    AddOamEntry(SCREEN_POSITION(113, 88 - player * 72), OBJ_32x32, 512);
    DuelState.screen_step += SAVE_ANIMATION_SPEED + 1;
    if (DuelState.screen_step > 31) return 1;
    return 0;
}
