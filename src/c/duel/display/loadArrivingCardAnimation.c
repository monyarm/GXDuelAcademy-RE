#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/SpriteLayout.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"

extern const u8 fx_sparkle[];
extern const struct SpriteLayout fx_sparkle_layout;

/* starts the sparkle, faster at a higher message speed */
void LoadArrivingCardAnimation(u16 a0) {
    struct ObjAnime *sparkle;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, fx_sparkle, 16, 4);
    sparkle = &DuelFieldState.screen_object;
    ObjAnimeInit(sparkle, &fx_sparkle_layout, OBJ_TILE_PALETTE(0x200, 1), 1);
    sparkle->tiles_2d = 1;
    sparkle->fixed_wait = 1;
    sparkle->speed = 7 - SAVE_ANIMATION_SPEED;
    ObjAnimeSetAnim(sparkle, a0 == 0, 0);
}
