#include "global.h"
#include "game/steps.h"
#include "game/obj_frame.h"

u16 F_080B056C(void);
u16 CardSelectionScreenMainLoop(void);
u16 F_080B06CC(void);
u16 F_080B06F4(void);

/* F_080B0744 */
const StepFunc card_select_steps_1[] = {
    F_080B056C, CardSelectionScreenMainLoop, F_080B06CC, F_080B06F4, NULL,
};

/* F_080B07A4 */
const StepFunc card_select_steps_2[] = {
    F_080B056C, CardSelectionScreenMainLoop, F_080B06CC, F_080B06F4, NULL,
};

/* F_080B0804 */
const StepFunc card_select_steps_3[] = {
    F_080B056C, CardSelectionScreenMainLoop, F_080B06CC, F_080B06F4, NULL,
};

/* the four corners of the cursor F_080B0D7C draws, in three sizes */
const struct ObjFrame card_cursor_frames[] = {
    {
        4,
        {
            {0, 0, 0, 0, 1, 0, 0},
            {1, 9, 0, 0, 1, 0, 0},
            {32, 0, 10, 0, 1, 0, 0},
            {33, 9, 10, 0, 1, 0, 0},
        },
    },
    {
        4,
        {
            {0, 1, 1, 0, 0, 0, 0},
            {1, 8, 1, 0, 0, 0, 1},
            {32, 1, 9, 0, 0, 0, 2},
            {33, 8, 9, 0, 1, 0, 0},
        },
    },
    {
        4,
        {
            {0, 2, 2, 0, 0, 0, 0},
            {1, 7, 2, 0, 0, 0, 1},
            {32, 2, 8, 0, 0, 0, 2},
            {33, 7, 8, 0, 1, 0, 0},
        },
    },
};
