#include "global.h"
#include "game/save.h"
#include "structs/IslandArea.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"

void FindNextMapAreas(void);

/* moves the cursor on to the area chosen, and shows an arrow for each way it can go from the one it is on */
void MoveMapCursor(void) {
    s32 x, y;
    u32 i;

    if (MapCursor.frames > 0) {
        s32 from_x = island_areas[MapCursor.from_area].pin_x;
        s32 from_y = island_areas[MapCursor.from_area].pin_y;
        s32 to_x = island_areas[MapCursor.to_area].pin_x;
        s32 to_y = island_areas[MapCursor.to_area].pin_y;

        MapCursor.frames_left -= SAVE_ANIMATION_SPEED + 1;
        MapCursor.frames_left = MapCursor.frames_left < 0 ? 0 : MapCursor.frames_left;
        MapCursor.x = (to_x + Div((from_x - to_x) * MapCursor.frames_left, MapCursor.frames)) * 16;
        MapCursor.y = (to_y + Div((from_y - to_y) * MapCursor.frames_left, MapCursor.frames)) * 16;
        if (MapCursor.frames_left == 0) {
            MapCursor.frames = 0;
            MapCursor.area = MapCursor.to_area;
            MapCursor.from_area = 0;
            MapCursor.to_area = 0;
            FindNextMapAreas();
        }
    }
    x = WHOLE_PIXELS(MapCursor.x - MapScreen.x);
    y = WHOLE_PIXELS(MapCursor.y - MapScreen.y);
    MapCursor.sprite->x = x;
    MapCursor.sprite->y = y;
    if (MapCursor.area != -1) {
        s32 away, picture, reach;

        if (++MapCursor.frame >= 30) MapCursor.frame = 0;
        away = Div(MapCursor.frame * 2, 30);
        picture = Div(MapCursor.frame * 6, 30) * 32;
        MapCursor.sprite->tile = 0x314;
        MapCursor.arrows[0]->x = x;
        MapCursor.arrows[0]->y = y - (reach = away + 11);
        MapCursor.arrows[1]->x = x;
        MapCursor.arrows[1]->y = y + reach;
        MapCursor.arrows[2]->x = x - reach;
        MapCursor.arrows[2]->y = y;
        MapCursor.arrows[3]->x = x + reach;
        MapCursor.arrows[3]->y = y;
        MapCursor.arrows[0]->tile = picture + 0x311;
        MapCursor.arrows[1]->tile = picture + 0x311;
        MapCursor.arrows[2]->tile = picture + 0x310;
        MapCursor.arrows[3]->tile = picture + 0x310;
        for (i = 0; i < 4; i++) {
            if (HAS_BIT(MapCursor.ways, i)) SHOW_SPRITE(MapCursor.arrows[i]);
            else HIDE_SPRITE(MapCursor.arrows[i]);
        }
    } else {
        MapCursor.sprite->tile = 0x316;
        for (i = 0; i < 4; i++) HIDE_SPRITE(MapCursor.arrows[i]);
    }
}
