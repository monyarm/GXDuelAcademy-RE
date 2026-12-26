#include "global.h"
#include "structs/MapBand.h"

void LoadMailIcon(u32 tile, u32 palette);
void DrawYouHaveMail(u32 tile, u32 palette);

/* the mail icon and "you have mail", still hidden */
void CreateMapMailSprites(void) {
    LoadMailIcon(0, 0);
    MapBand.icon = AllocateSprite(4, 28, 0);
    MapBand.icon->shape = SPRITE_SHAPE(32, 16);
    MapBand.icon->palette = 0;
    MapBand.icon->flags |= SPRITE_BLEND | SPRITE_HIDDEN;
    SET_SPRITE_PRIORITY(MapBand.icon, 0);
    SET_SPRITE_ORDER(MapBand.icon, 0);
    DrawYouHaveMail(4, 1);
    MapBand.text_count = CreateSprites(MapBand.text, HALVES(240, 28), HALVES(28, 2), HALVES(4, 1),
                                       SPRITE_BLEND | SPRITE_HIDDEN);
}
