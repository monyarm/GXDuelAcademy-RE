#include "global.h"
#include "structs/ScreenWork.h"

/* a line of text running through the background, from right to left */
struct RunningText
{
    u8 unk_0[20];
    u8 scroll;
    u8 width;  /* of the text, in tiles */
    u8 column; /* the next one to draw */
};
#define RUNNING_TEXT ((struct RunningText *)&ScreenWork)

/* moves the text by a pixel, and draws its next column each 8 of them; it comes again after a gap of 5 columns */
void ScrollRunningText(void) {
    u8 line = RUNNING_TEXT->scroll + 48;

    if ((line & 7) == 0) {
        u8 x = (line >> 3) + 25;
        u8 column;
        u16 *dst;
        u32 tile;

        if (x > 31) x -= 32;
        column = RUNNING_TEXT->column + 25;
        if (column >= RUNNING_TEXT->width + 5) {
            s32 left = column - 5;

            column = left - RUNNING_TEXT->width;
        }
        dst = (u16 *)((u8 *)&VRAM + 0xC00) + x;
        tile = (column + 1) & 0x1FF;
        if (column > RUNNING_TEXT->width) {
            *dst = 0;
            ((u16 *)((u8 *)&VRAM + 0xC40))[x] = 0;
        } else {
            *dst = tile;
            ((u16 *)((u8 *)&VRAM + 0xC40))[x] = tile + 64;
        }
        if (++RUNNING_TEXT->column >= RUNNING_TEXT->width + 5) RUNNING_TEXT->column = 0;
    }
    REG_BG1HOFS = ++RUNNING_TEXT->scroll;
}
