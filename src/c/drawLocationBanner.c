#include "global.h"
#include "event_ids.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/text.h"
#include "rooms.h"
#include "characters.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
/* the tiles and the map start with their size in bytes */
extern const u32 *const location_banner_tiles;
extern const u16 *const location_banner_palette;
extern const u32 *const location_banner_map;
extern const char location_title_zane[];
const char *LoadPlaceName(u32 room);
void DrawLocationBanner(void) {
    const char *name = LoadPlaceName(SaveData.room);
    s32 x;
    if (SysState.event == EVENT_BLAIRS_SECRET && SaveData.room == ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM)
        name = location_title_zane;
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x124), location_banner_tiles + 1, *location_banner_tiles);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 0x100), location_banner_map + 1, *location_banner_map);
    CopyData(BG_PALETTE(13), location_banner_palette, 32);
    if (name) {
        InitTextCanvas(24, 2);
        SET_TEXT_FONT(1, 1, 0);
        x = 96 - (MeasureText(0, 0, TEXT_UNREAD | 1, name) & 0xFFFF) / 2;
        DrawText(x, 2, TEXT_OUTLINE | TEXT_UNREAD | 15, name);
        DrawText(x, 2, TEXT_UNREAD | 2, name);
        DrawTextOnObj(BG_TILE_ADDRESS(2, 0x127), 0);
    }
}
