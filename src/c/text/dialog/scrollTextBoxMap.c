#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

u32 GetDialogueMap(void);
void CopyData(void *dst, const void *src, u32 size);

/* moves the lines of the text box up by `lines` and empties the ones below */
void ScrollTextBoxMap(u32 lines) {
    struct Dialogue *dialogue = SysState.dialogue;
    u16 *map;
    u32 width, height, row, i;
    u16 palette;
    u8 blank;

    if (dialogue == NULL) return;
    map = (u16 *)(GetDialogueMap() + HIGH_BYTE(dialogue->position) * 64 + 66);
    width = LOW_BYTE(dialogue->size) - 2;
    height = HIGH_BYTE(dialogue->size) - 2;
    palette = DIALOGUE_PALETTE(dialogue) << 12;
    blank = (dialogue->flags & DIALOGUE_WINDOW) != 0;
    if (lines == 0 || lines > height) return;
    for (i = 0; i < height - lines; i++) {
        CopyData(map, map + lines * 32, width * 2);
        map += 32;
    }
    for (row = height - lines; row < height; row++) {
        for (i = 0; i < width; i++) *map++ = (dialogue->window_tile + blank) | palette;
        map += 32 - width;
    }
}
