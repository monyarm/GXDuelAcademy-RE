#include "global.h"
#include "game/map.h"
#include "structs/MapMenu.h"

s32 SlideOutLocationPicture(void);
s32 Mod(s32, s32);
void SlideInMapMenuEntry(u32 index);
void SlideOutMapMenuEntry(u32 index);
void RunMapAreaName(void);
void MoveMapMenu(void);
void PlaceMapCharacterIcons(void);
void ShowMapCursor(u16 shown);
void ShowMapPins(u16 show);
void FreeMapMenuSprites(void);

/* slides the menu and the picture out and goes back to the areas */
s32 CloseMapMenu(void) {
    s32 done = 0;

    switch (SysState.step_2) {
        case 0: {
            s32 moving = 0;
            u32 i;

            for (i = 0; i < MapScreen.menu_count; i++) {
                if (MapMenu[i].frames > 0) {
                    moving = 1;
                    break;
                }
            }
            if (MapScreen.picture_moves) moving = 1;
            if (!moving) SysState.step_2++;
            break;
        }
        case 1:
            if (Mod(MapScreen.menu_frame, 4) == 0) {
                u32 next = Div(MapScreen.menu_frame, 4);

                if (next >= MapScreen.menu_count) {
                    MapScreen.menu_frame = 0;
                    SysState.step_2++;
                } else {
                    SlideInMapMenuEntry(next);
                }
            }
            MapScreen.menu_frame++;
            break;
        case 2:
            if (MapMenu[MapScreen.menu_count - 1].frames <= 0) {
                u32 i;

                for (i = 0; i < MapScreen.menu_count; i++) SlideOutMapMenuEntry(i);
                MapScreen.picture_moves = 1;
                SysState.step_2++;
            }
            break;
        case 3:
            if (MapMenu[MapScreen.menu_count - 1].frames <= 0) SysState.step_2++;
            break;
        case 4:
            if (MapScreen.picture_moves && SlideOutLocationPicture() == 1) {
                MapScreen.picture_moves = 0;
                SysState.step_2++;
            }
            break;
        case 5:
            ShowMapCursor(1);
            ShowMapPins(1);
            FreeMapMenuSprites();
            MapScreen.menu_frame = 0;
            NEXT_MAP_STEP(MAP_STEP_CHOOSE_AREA);
            done = 1;
            break;
    }
    RunMapAreaName();
    if (!done) {
        MoveMapMenu();
        PlaceMapCharacterIcons();
    }
    if (MapScreen.picture_moves && SlideOutLocationPicture() == 1) MapScreen.picture_moves = 0;
    return done;
}
