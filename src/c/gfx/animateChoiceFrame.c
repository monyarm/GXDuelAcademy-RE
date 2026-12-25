#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

s32 Div(s32 a, s32 b);
void ShowChoiceInColor(u32 n);

/* moves the four corners of the frame to the choice made and lets its colours go round */
void AnimateChoiceFrame(u16 has_cards) {
    struct ExamScreen *screen = SysState.exam_screen;
    u16 *palette = (u16 *)OBJ_PALETTE(1);
    u16 first;
    u32 i;

    if (screen->choice_moving) {
        s32 passed = screen->move_frames - --screen->move_timer;

        screen->frame_x = screen->frame_from_x +
                          Div((screen->frame_to_x - screen->frame_from_x) * passed, screen->move_frames);
        screen->frame_y = screen->frame_from_y +
                          Div((screen->frame_to_y - screen->frame_from_y) * passed, screen->move_frames);
        if (screen->move_timer == 0) {
            if (has_cards == 1) ShowChoiceInColor(screen->choice);
            screen->move_frames = 0;
            screen->move_timer = 0;
            screen->choice_moving = 0;
            screen->show_card_name = 1;
        }
    }
    MoveSprites(screen->arrows, 4, POSITION(screen->frame_x, screen->frame_y));
    first = palette[8];
    for (i = 8; i <= 14; i++) palette[i] = palette[i + 1];
    palette[15] = first;
}
