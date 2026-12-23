#include "global.h"
#include "structs/FieldView.h"
#include "structs/SaveData.h"

/* scrolls the third field layout to the view asked for; 1 when it is there */
u16 ScrollFieldView(void) {
    s32 frames;
    s32 speed;
    s32 value = (u16)(SAVE_ANIMATION_SPEED - 1) <= 1 ? 8 : (SAVE_ANIMATION_SPEED + 1) * 4;

    speed = value;
    switch (FieldView.step) {
        case 0:
            FieldView.left = 0;
            switch (FieldView.view) {
                case 3:
                    FieldView.left = 0;
                    if (FieldView.scroll == 80) FieldView.far = 1;
                    else FieldView.far = 0;
                    break;
                case 2:
                    FieldView.left = 48;
                    break;
                case 1:
                    FieldView.left = 80;
                    if (FieldView.scroll == 0) FieldView.far = 1;
                    else FieldView.far = 0;
                    break;
            }
            FieldView.left -= FieldView.scroll;
            if ((s16)FieldView.left < 0) frames = 0;
            else frames = FieldView.left / speed;
            FieldView.frames = frames;
            FieldView.step++;
            break;
        case 1:
            if (FieldView.left == 0) {
                FieldView.moving = 0;
                FieldView.step = 0;
                return 1;
            }
            if ((s16)FieldView.left < 0) {
                FieldView.scroll -= speed;
                FieldView.left += speed;
                FieldView.frames++;
            } else {
                FieldView.scroll += speed;
                FieldView.left -= speed;
                FieldView.frames--;
            }
            break;
    }
    return 0;
}

u16 ScrollFieldViewTo(u8 view) {
    FieldView.view = view;
    return ScrollFieldView();
}
