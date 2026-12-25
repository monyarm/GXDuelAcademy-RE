#include "global.h"
#include "game/field_view.h"

/* only in the third layout; 1 when it is there */
u16 ScrollFieldView(void) {
    s32 speed = GetScrollSpeed();

    switch (FieldView.step) {
        case 0:
            PLAN_VIEW_SCROLL(FieldView.view, speed)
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
