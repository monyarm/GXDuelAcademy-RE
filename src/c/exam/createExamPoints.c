#include "global.h"
#include "structs/Sprite.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 GetCharacterWidth(void);

/* the sprites that show the points, hidden at first */
void CreateExamPoints(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    for (i = 0; i < 3; i++) {
        screen->points_sprites[i] = AllocateSprite(GetCharacterWidth() * (i << 1) + 8, 142, i * 64 + 158);
        screen->points_sprites[i]->shape = SPRITE_SHAPE(16, 16);
        screen->points_sprites[i]->palette = 15;
        SET_SPRITE_PRIORITY(screen->points_sprites[i], 0);
        SET_SPRITE_ORDER(screen->points_sprites[i], 0);
        HIDE_SPRITE(screen->points_sprites[i]);
    }
}
