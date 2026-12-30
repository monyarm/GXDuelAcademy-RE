#include "global.h"
#include "gba/gba_bits.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"
#include "video.h"

#define ARROW_FRAMES 3 /* shown for 8 frames each */

/* the upper and the lower tile of each frame of the arrow, after Dialogue.window_tile */
extern const u16 text_arrow_tiles[ARROW_FRAMES][2], boxed_text_arrow_tiles[ARROW_FRAMES][2];

u32 GetDialogueMap(void);

/* waits for a key with the arrow in the box's corner; it goes on by itself after 15 */
s32 WaitForDialogueAdvance(void) {
    struct Dialogue *dialogue = SysState.dialogue;
    s32 done, draw, frame, wait;

    if (dialogue == NULL) return 1;
    done = 0;
    dialogue->talking = 0;
    if (!dialogue->step_started) {
        dialogue->countdown = 15 << 8;
        dialogue->step_started = 1;
    }
    frame = LOW_BYTE(dialogue->countdown);
    wait = (u16)dialogue->countdown >> 8;
    draw = 0;
    switch ((s16)dialogue->substep) {
        case 0:
            draw = 1;
            wait--;
            if (wait != 0) {
                if ((SysState.keys_pressed & (KEY_A | KEY_B)) || (SysState.keys_held & KEY_R)) {
                    wait = 0;
                    dialogue->substep = 2;
                }
            } else dialogue->substep++;
            break;
        case 1:
            draw = 1;
            if (SysState.keys_held & (KEY_A | KEY_B | KEY_RIGHT | KEY_LEFT | KEY_UP | KEY_DOWN | KEY_R)) {
                wait = 0;
                dialogue->substep = 2;
            }
            break;
        case 2:
            if (dialogue->new_page) dialogue->step = DIALOGUE_STEP_BEFORE(DIALOGUE_STEP_NEW_PAGE);
            else if (dialogue->text_over) dialogue->step = DIALOGUE_STEP_BEFORE(DIALOGUE_STEP_CLOSE);
            else dialogue->step = DIALOGUE_STEP_BEFORE(DIALOGUE_STEP_NEW_LINE);
            done = 1;
            break;
    }
    if (draw == 1 || done == 1) {
        u16 window = dialogue->flags & DIALOGUE_WINDOW;
        s32 inside = window != 0; /* the tile of the empty box; without one, tile 0 is empty */
        u16 *cell = (u16 *)GetDialogueMap() + LOW_BYTE(dialogue->position) + LOW_BYTE(dialogue->size) +
                    ((HIGH_BYTE(dialogue->position) + HIGH_BYTE(dialogue->size)) * BG_MAP_WIDTH -
                     (3 * BG_MAP_WIDTH + 2));
        u16 palette = MAP_TILE(0, DIALOGUE_PALETTE(dialogue));

        cell[0] = (dialogue->window_tile + (u8)inside) | palette;
        cell[BG_MAP_WIDTH] = (dialogue->window_tile + inside) | palette;
        if (draw == 1) {
            frame += 2;
            while (frame >= ARROW_FRAMES * 16) frame -= ARROW_FRAMES * 16;
            if (!(dialogue->flags & DIALOGUE_WINDOW)) {
                cell[0] = (dialogue->window_tile + text_arrow_tiles[frame >> 4][0]) | palette;
                cell[BG_MAP_WIDTH] = (dialogue->window_tile + text_arrow_tiles[frame >> 4][1]) | palette;
            } else {
                cell[0] = (dialogue->window_tile + boxed_text_arrow_tiles[frame >> 4][0]) | palette;
                cell[BG_MAP_WIDTH] =
                    (dialogue->window_tile + boxed_text_arrow_tiles[frame >> 4][1]) | palette;
            }
        }
    }
    dialogue->countdown = HALFWORD(frame, wait);
    return done;
}
