#ifndef GAME_FIELD_VIEW_H
#define GAME_FIELD_VIEW_H

#include "game/save.h"
#include "structs/FieldView.h"

/* pixels a frame */
static inline s32 GetScrollSpeed(void) {
    return (u16)(SAVE_ANIMATION_SPEED - 1) <= 1 ? 8 : (SAVE_ANIMATION_SPEED + 1) * 4;
}

/* how far the field is from the part it is to show, and for how many frames it scrolls */
#define PLAN_VIEW_SCROLL(to, speed)                        \
    FieldView.left = 0;                                    \
    switch (to) {                                          \
        case FIELD_VIEW_UPPER:                             \
            FieldView.left = 0;                            \
            if (FieldView.scroll == 80) FieldView.far = 1; \
            else FieldView.far = 0;                        \
            break;                                         \
        case FIELD_VIEW_MIDDLE:                            \
            FieldView.left = 48;                           \
            break;                                         \
        case FIELD_VIEW_LOWER:                             \
            FieldView.left = 80;                           \
            if (FieldView.scroll == 0) FieldView.far = 1;  \
            else FieldView.far = 0;                        \
            break;                                         \
    }                                                      \
    FieldView.left -= FieldView.scroll;                    \
    if ((s16)FieldView.left < 0) FieldView.frames = 0;     \
    else FieldView.frames = FieldView.left / speed;

#endif
