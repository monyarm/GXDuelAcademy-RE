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
    dialogue->unk_198_3 = 1;
    speed = (u16)dialogue->speed;
    pixels = (dialogue->speed >> 16) + speed;
    cell = (u16 *)GetDialogueMap() + ((u8)dialogue->position + 33) + dialogue->column +
           ((dialogue->position >> 8) + dialogue->row * 2) * 32;
    while (pixels > 15) {
        cell[0] = dialogue->first_tile + dialogue->column + ((u8)dialogue->size - 2) * dialogue->line * 2;
        cell[0] |= (*(u16 *)&dialogue->bg >> 8) << 12;
        cell[32] = dialogue->first_tile + (u8)dialogue->size + (dialogue->column - 2) +
                   ((u8)dialogue->size - 2) * dialogue->line * 2;
        cell[32] |= (*(u16 *)&dialogue->bg >> 8) << 12;
        dialogue->column++;
        cell++;
        pixels -= 16;
        if (dialogue->column >= dialogue->line_length || dialogue->column >= (u8)dialogue->size - 2) {
            dialogue->speed = (u16)speed | pixels << 16;
            return 1;
        }
    }
    dialogue->speed = speed | pixels << 16;
    return 0;
}
