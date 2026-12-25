#include "global.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"

void CreateMapCursor(void);
void ScrollMapToCursor(void);
void LoadIslandMap(u32 period);
void CreateMapPins(void);
void CreateMapAreaNameSprites(void);
void CreateLocationPictureSprites(void);
void CreateCharacterIcons(void);
void MoveMapCursor(void);

/* around the cursor */
s32 OpenIslandMap(void) {
    CreateMapCursor();
    MapScreen.x = (MapCursor.x - 120 * 16) & ~127;
    MapScreen.y = (MapCursor.y - 80 * 16) & ~127;
    ScrollMapToCursor();
    MapScreen.drawn_x = MapScreen.x >> 4;
    MapScreen.drawn_y = MapScreen.y >> 4;
    LoadIslandMap(SaveData.period);
    CreateMapPins();
    CreateMapAreaNameSprites();
    CreateLocationPictureSprites();
    CreateCharacterIcons();
    MoveMapCursor();
    SHOW_SPRITE(MapCursor.sprite);
    return 1;
}
