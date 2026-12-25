#include "global.h"
#include "structs/TextState.h"
#include "structs/Tutorial.h"

extern const u8 ui_hand_cursor[];

void DrawTutorialHand(u32 position, u32 mode);

/* at one of its positions for some frames; 1 once they are over */
u32 ShowTutorialHand(u16 index, u16 frames) {
    switch (Tutorial.state) {
        case 0:
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x2B40, ui_hand_cursor, 4, 8);
            Tutorial.state++;
            Tutorial.frames = 0;
            break;
        case 1:
            if (Tutorial.frames++ > frames) {
                Tutorial.state = 0;
                Tutorial.frames = 0;
                return 1;
            }
            DrawTutorialHand(tutorial_hand_positions[index].position, tutorial_hand_positions[index].mode);
            break;
    }
    return 0;
}
