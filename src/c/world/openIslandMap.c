#include "global.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"

void F_080EB7C4(void);
void ScrollMapToCursor(void);
void LoadIslandMap(u32 period);
void F_080EC1B4(void);
void CreateMapAreaNameSprites(void);
void CreateLocationPictureSprites(void);
void CreateCharacterIcons(void);
void F_080EBB70(void);

/* around the cursor */
s32 OpenIslandMap(void) {
    F_080EB7C4();
    MapScreen.x = (MapCursor.x - 120 * 16) & ~127;
    MapScreen.y = (MapCursor.y - 80 * 16) & ~127;
    ScrollMapToCursor();
    MapScreen.drawn_x = MapScreen.x >> 4;
    MapScreen.drawn_y = MapScreen.y >> 4;
    LoadIslandMap(SaveData.period);
    F_080EC1B4();
    CreateMapAreaNameSprites();
    CreateLocationPictureSprites();
    CreateCharacterIcons();
    F_080EBB70();
    SHOW_SPRITE(MapCursor.sprite);
    return 1;
}
