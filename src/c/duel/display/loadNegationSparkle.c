#include "global.h"
#include "sheets.h"
#include "structs/ObjAnime.h"
#include "structs/SpriteLayout.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"

extern const struct SpriteLayout fx_sparkle_layout;

/* starts the sparkle, faster at a higher message speed */
void LoadNegationSparkle(u16 card) {
    struct ObjAnime *sparkle;

    LOAD_SHEET(OBJ_TILE_ADDRESS(0x200), fx_sparkle);
    sparkle = &DuelFieldState.objects[1];
    ObjAnimeInit(sparkle, &fx_sparkle_layout, OBJ_TILE_PALETTE(0x200, 1), 1);
    sparkle->tiles_2d = 1;
    sparkle->fixed_wait = 1;
    sparkle->speed = 7 - SAVE_ANIMATION_SPEED;
    ObjAnimeSetAnim(sparkle, card == 0, 0);
}
