#include "global.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"

void F_080EB7C4(void);
void ScrollMapToCursor(void);
void F_080EC098(u32 period);
void F_080EC1B4(void);
void F_080EC3F4(void);
void F_080ECC54(void);
void CreateCharacterIcons(void);
void F_080EBB70(void);

/* opens the island map around the cursor */
s32 OpenIslandMap(void) {
    F_080EB7C4();
    MapScreen.x = (MapCursor.x - 120 * 16) & ~127;
    MapScreen.y = (MapCursor.y - 80 * 16) & ~127;
    ScrollMapToCursor();
    MapScreen.drawn_x = MapScreen.x >> 4;
    MapScreen.drawn_y = MapScreen.y >> 4;
    F_080EC098(SaveData.period);
    F_080EC1B4();
    F_080EC3F4();
    F_080ECC54();
    CreateCharacterIcons();
    F_080EBB70();
    MapCursor.sprite->flags &= 0xFCFF;
    return 1;
}
