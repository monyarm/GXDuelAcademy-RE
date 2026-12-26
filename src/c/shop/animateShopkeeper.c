#include "global.h"
#include "structs/ShopState.h"

u16 GetRandomBlinkTime(void);
void DrawShopkeeperFace(u32 expression, u32 eye_frame, u32 mouth_frame);

/* blinks and moves the mouth while speaking */
void AnimateShopkeeper(u16 expression, u16 redraw) {
    s32 changed = 0;

    if (redraw || ShopState.expression != expression) {
        ShopState.expression = expression;
        ShopState.blinking = 0;
        ShopState.eye_frame = 0;
        ShopState.blink_timer = GetRandomBlinkTime();
        changed = 1;
    }
    if (ShopState.speaking) {
        if (ShopState.mouth_frame++ > 15) {
            ShopState.mouth_frame = 0;
            changed = 1;
        } else changed = 1;
    }
    if (ShopState.blinking) {
        if (ShopState.eye_frame++ > 7) {
            ShopState.blinking = 0;
            ShopState.eye_frame = 0;
            ShopState.blink_timer = GetRandomBlinkTime();
        }
        changed = 1;
    } else if (ShopState.expression != 1) {
        if (--ShopState.blink_timer == 0) ShopState.blinking = 1;
        changed = 1;
    }
    if (changed) DrawShopkeeperFace(ShopState.expression, ShopState.eye_frame, ShopState.mouth_frame);
}
