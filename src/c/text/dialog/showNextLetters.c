#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

u32 GetDialogueMap(void);

/* puts the next letters of the drawn text on the map, by the speed of the text; 1 at the end of the line */
s32 ShowNextLetters(void) {
    struct Dialogue *dialogue = SysState.dialogue;
    u16 *cell;
    s32 speed, pixels;

    if (dialogue == NULL) return 1;
    dialogue->talking = 1;
    speed = TEXT_SPEED_PIXELS(dialogue->speed);
    pixels = TEXT_SPEED_DUE(dialogue->speed) + speed;
    cell = (u16 *)GetDialogueMap() + (LOW_BYTE(dialogue->position) + 33) + dialogue->column +
           (HIGH_BYTE(dialogue->position) + dialogue->row * 2) * 32;
    while (pixels > 15) {
        cell[0] =
            dialogue->first_tile + dialogue->column + (LOW_BYTE(dialogue->size) - 2) * dialogue->line * 2;
        cell[0] |= DIALOGUE_PALETTE(dialogue) << 12;
        cell[32] = dialogue->first_tile + LOW_BYTE(dialogue->size) + (dialogue->column - 2) +
                   (LOW_BYTE(dialogue->size) - 2) * dialogue->line * 2;
        cell[32] |= DIALOGUE_PALETTE(dialogue) << 12;
        dialogue->column++;
        cell++;
        pixels -= 16;
        if (dialogue->column >= dialogue->line_length || dialogue->column >= LOW_BYTE(dialogue->size) - 2) {
            dialogue->speed = TEXT_SPEED((u16)speed, pixels);
            return 1;
        }
    }
    dialogue->speed = TEXT_SPEED(speed, pixels);
    return 0;
}
