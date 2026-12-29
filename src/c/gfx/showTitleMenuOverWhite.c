#include "global.h"
#include "audio_ids.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

extern const u8 ui_title_menu_buttons_layout[];
s32 FadeOutToWhite(u16 frames);
s32 FadeInFromWhite(u16 frames);
void FadeOutMusic(void);
void PlayMusic(enum Music song);

/* goes from the title's pictures to its menu through white; returns 1 once it is shown */
s32 ShowTitleMenuOverWhite(void) {
    s32 i;

    switch (TITLE_SCREEN->step) {
        case 0:
            if (FadeOutToWhite(SAVE_ANIMATION_SPEED + 1)) {
                FadeOutMusic();
                TITLE_SCREEN->step++;
            }
            return 0;
        case 1:
            REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2;
            REG_BG2VOFS = 256;
            REG_BG3VOFS = 352;
            for (i = 0; i < 3; i++) {
                struct ObjAnime *object = &TITLE_SCREEN->objects[i];

                ObjAnimeInit(object, ui_title_menu_buttons_layout, OBJ_TILE_PALETTE(512, 0), 1);
                ObjAnimeSetAnim(object, i, 1);
                object->tiles_2d = 1;
                object->piece_palettes = 1;
            }
            if (TITLE_SCREEN->has_save == 1) {
                ObjAnimeSetAnim(&TITLE_SCREEN->objects[0], IS_JAPANESE_ROM() ? 2 : 6, 1);
                ObjAnimeSetAnim(&TITLE_SCREEN->objects[1], IS_JAPANESE_ROM() ? 3 : 7, 1);
            } else ObjAnimeSetAnim(&TITLE_SCREEN->objects[0], IS_JAPANESE_ROM() ? 1 : 5, 1);
            TITLE_SCREEN->intro_part = 7;
            TITLE_SCREEN->step++;
            TITLE_SCREEN->menu_shown = 1;
            return 0;
        case 2:
            if (FadeInFromWhite(SAVE_ANIMATION_SPEED + 1)) {
                PlayMusic(MUSIC_TITLE);
                TITLE_SCREEN->step++;
            }
            return 0;
        default:
            return 1;
    }
    return 0;
}
