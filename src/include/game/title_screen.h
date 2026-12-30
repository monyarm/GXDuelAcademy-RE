#ifndef GAME_TITLE_SCREEN_H
#define GAME_TITLE_SCREEN_H

#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

/* the places in title_steps; RunTitleScreen adds one when a step is over */
enum TitleStep
{
    TITLE_STEP_INIT = 0,
    TITLE_STEP_SET_UP = 1,
    TITLE_STEP_FADE_IN = 3,
    TITLE_STEP_INTRO = 4,
    TITLE_STEP_MENU = 5,
    TITLE_STEP_ERASE_WARNING = 8,
    TITLE_STEP_ERASE = 12,
    TITLE_STEP_START_GAME = 13,
    TITLE_STEP_FADE_OUT = 14,
    TITLE_STEP_OVER = 15,
};
#define END_TITLE_STEP_WITH(next) SysState.step_1 = (next) - 1

/* the animations of ui_title_menu_buttons_layout; the English ones follow behind */
enum TitleMenuAnim
{
    NEW_GAME_CHOSEN = 1,
    NEW_GAME_NOT_CHOSEN = 2,
    CONTINUE_CHOSEN = 3,
    CONTINUE_NOT_CHOSEN = 4,
    TITLE_MENU_LANGUAGE_ANIMS = 4,
};
#define MENU_ANIM(anim)            (IS_JAPANESE_ROM() ? (anim) : (anim) + TITLE_MENU_LANGUAGE_ANIMS)
#define SET_MENU_ANIM(entry, anim) ObjAnimeSetAnim(&TITLE_SCREEN->objects[entry], MENU_ANIM(anim), 1)

/* TitleScreen.choice */
enum TitleChoice
{
    TITLE_NEW_GAME = 0,
    TITLE_CONTINUE = 1,
};

/* with a saved game the menu begins at its second entry */
#define SHOW_FIRST_CHOICE()                    \
    if (TITLE_SCREEN->has_save == 1) {         \
        SET_MENU_ANIM(0, NEW_GAME_NOT_CHOSEN); \
        SET_MENU_ANIM(1, CONTINUE_CHOSEN);     \
    } else SET_MENU_ANIM(0, NEW_GAME_CHOSEN)

#define LOAD_MENU_SPRITES()                                                              \
    for (i = 0; i < 3; i++) {                                                            \
        struct ObjAnime *object = &TITLE_SCREEN->objects[i];                             \
                                                                                         \
        ObjAnimeInit(object, ui_title_menu_buttons_layout, OBJ_TILE_PALETTE(512, 0), 1); \
        ObjAnimeSetAnim(object, i, 1);                                                   \
        object->tiles_2d = 1;                                                            \
        object->piece_palettes = 1;                                                      \
    }

extern const u8 ui_title_menu_buttons_layout[];

s32 FadeOutToWhite(u16 frames);
s32 FadeInFromWhite(u16 frames);
void UpdateTitleScreen(void);
void DrawTitleMenu(void);

#endif
