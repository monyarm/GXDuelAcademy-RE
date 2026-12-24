#include "global.h"
#include "game/map.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

s32 FadeIn(u32 speed);
s32 FadeOut(u32 speed);
void FadeScreenToBlack(void);
void MoveSprites(struct ObjWindowPiece **sprites, u32 count, u32 position);
void FreeSprite(struct ObjWindowPiece *sprite);

/* shows the date in the middle of the screen; returns 1 when it is gone */
u32 ShowDate(struct ObjWindowPiece **sprites, u32 count, u32 *step, s32 *timer) {
    u32 done = 0;
    /* the first sprite's scale_x holds the width of the text (CreateDateSprites) */
    s32 x = (240 - sprites[0]->scale_x) >> 1;
    u32 i;

    switch (*step) {
        case 0:
            MoveSprites(sprites, count, (u16)x | 72 << 16);
            REG_DISPCNT = DISPCNT_OBJ;
            *timer = 30;
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 1) (*step)++;
            break;
        case 1:
            if (*timer > SAVE_ANIMATION_SPEED + 1) *timer -= SAVE_ANIMATION_SPEED + 1;
            else {
                *timer = 90;
                (*step)++;
            }
            MoveSprites(sprites, count, (u16)x | 72 << 16);
            break;
        case 2:
            if (SysState.keys_pressed & (KEY_A | KEY_B)) *timer = 0;
            if (*timer > SAVE_ANIMATION_SPEED + 1) *timer -= SAVE_ANIMATION_SPEED + 1;
            else {
                *timer = 30;
                (*step)++;
            }
            break;
        case 3:
            FadeOut(SAVE_ANIMATION_SPEED + 1);
            if (*timer > SAVE_ANIMATION_SPEED + 1) *timer -= SAVE_ANIMATION_SPEED + 1;
            else {
                *timer = 0;
                (*step)++;
            }
            MoveSprites(sprites, count, (u16)x | 72 << 16);
            break;
        case 4:
            for (i = 0; i < count; i++) FreeSprite(sprites[i]);
            SysState.date_shown = 1;
            FadeScreenToBlack();
            done = 1;
            break;
    }
    return done;
}
