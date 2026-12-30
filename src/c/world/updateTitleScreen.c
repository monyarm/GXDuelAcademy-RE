#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "game/title_screen.h"

extern const u16 bg_title_scenery_palettes[][17][96];

#define BACKDROP &TITLE_SCREEN->objects[0]
#define FRONT    &TITLE_SCREEN->objects[1]
#define LAST     &TITLE_SCREEN->objects[2]

#define DRAW_PICTURE(object, position, priority) \
    ObjAnimeDraw(object, position, 0, priority); \
    ObjAnimeUpdate(object)

/* draws the pictures of the title's intro where they are, or its menu, and lets the time of day of the scenery behind
   the menu go on */
void UpdateTitleScreen(void) {
    s32 i;

    REG_BG3HOFS = TITLE_SCREEN->scroll++ / 2;
    switch (SysState.step_1) {
        case TITLE_STEP_FADE_IN:
            if (!TITLE_SCREEN->menu_shown) {
                DRAW_PICTURE(BACKDROP, POSITION(0, 96), 0);
            } else DrawTitleMenu();
            break;
        case TITLE_STEP_INTRO:
            if (TITLE_SCREEN->menu_shown) DrawTitleMenu();
            switch (TITLE_SCREEN->intro_part) {
                case INTRO_RISE:
                    DRAW_PICTURE(BACKDROP, POSITION(0, 96), 0);
                    DRAW_PICTURE(FRONT, POSITION(48, 128 - TITLE_SCREEN->intro_frame / 4), 0);
                    REG_BG3VOFS = TITLE_SCREEN->intro_frame / 8 + 328;
                    break;
                case INTRO_REST:
                    DRAW_PICTURE(BACKDROP, POSITION(0, 96), 0);
                    DRAW_PICTURE(FRONT, POSITION(48, 80), 1);
                    break;
                case INTRO_FALL:
                    if (TITLE_SCREEN->intro_frame < 8) {
                        DRAW_PICTURE(BACKDROP, POSITION(0, TITLE_SCREEN->intro_frame * 8 + 96), 0);
                    }
                    if (TITLE_SCREEN->intro_frame < 14) {
                        DRAW_PICTURE(FRONT, POSITION(48, TITLE_SCREEN->intro_frame * 8 + 80), 1);
                    }
                    REG_BG3VOFS = 328 - TITLE_SCREEN->intro_frame * 8;
                    if (TITLE_SCREEN->intro_frame > 24)
                        ObjAnimeDraw(LAST, POSITION(88, TITLE_SCREEN->intro_frame * 8 + 248), 0, 0);
                    break;
                case INTRO_TO_WHITE:
                    ObjAnimeDraw(LAST, POSITION(88, 0), 0, 0);
                    break;
                case INTRO_FROM_WHITE:
                    break;
                case INTRO_SCROLL:
                    REG_BG3VOFS = TITLE_SCREEN->intro_frame * 2 + 96;
                    REG_BG2VOFS = (TITLE_SCREEN->intro_frame - 1) * 2;
                    break;
                case INTRO_LOAD_MENU:
                    if (!TITLE_SCREEN->menu_shown) {
                        LOAD_MENU_SPRITES()
                    } else DrawTitleMenu();
                    break;
            }
            break;
        case TITLE_STEP_MENU:
            if (TITLE_SCREEN->palette_running) {
                if (TITLE_SCREEN->palette_frames++ % 12 == 11) {
                    TITLE_SCREEN->palette_step++;
                    if (TITLE_SCREEN->palette_step > 16) {
                        TITLE_SCREEN->palette_step = 0;
                        TITLE_SCREEN->palette++;
                        if (TITLE_SCREEN->palette > 2) {
                            TITLE_SCREEN->palette = 0;
                            TITLE_SCREEN->day_cycles++;
                        }
                        TITLE_SCREEN->palette_running = 0;
                    }
                    LoadDataInWordChuncks(
                        BG_PALETTE(0),
                        bg_title_scenery_palettes[TITLE_SCREEN->palette][TITLE_SCREEN->palette_step],
                        sizeof(bg_title_scenery_palettes[0][0]));
                    TITLE_SCREEN->palette_frames = 0;
                }
            } else if (TITLE_SCREEN->palette_frames++ > 600) {
                TITLE_SCREEN->palette_running = 1;
                TITLE_SCREEN->palette_frames = 0;
            }
            break;
    }
}
