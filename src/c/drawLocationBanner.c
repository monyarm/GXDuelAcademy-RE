#include "global.h"
#include "event_ids.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/text.h"
#include "rooms.h"
#include "characters.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
extern const u32 *const location_banner_set;
extern const u32 *const b1 asm("location_banner_set + 4");
extern const u32 *const b2 asm("location_banner_set + 8");
extern const char location_title_zane[];
const char *LoadPlaceName(u32 room);
void DrawLocationBanner(void) {
    const char *name = LoadPlaceName(SaveData.room);
    s32 x;
    if (SysState.event == EVENT_BLAIRS_SECRET && SaveData.room == ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM)
        name = location_title_zane;
    LoadDataInWordChuncks((u8 *)&VRAM + 0xA480, location_banner_set + 1, *location_banner_set);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xE000, b2 + 1, *b2);
    CopyData((u8 *)&PLTT + 0x1A0, b1, 32);
    if (name) {
        InitTextCanvas(24, 2);
        SET_TEXT_FONT(1, 1, 0);
        x = 96 - (MeasureText(0, 0, TEXT_UNREAD | 1, name) & 0xFFFF) / 2;
        DrawText(x, 2, TEXT_OUTLINE | TEXT_UNREAD | 15, name);
        DrawText(x, 2, TEXT_UNREAD | 2, name);
        DrawTextOnObj((u8 *)&VRAM + 0xA4E0, 0);
    }
}
