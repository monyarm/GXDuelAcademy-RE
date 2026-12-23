#include "global.h"
#include "structs/TextState.h"
#include "structs/Tutorial.h"

extern const u8 ui_hand_cursor[];

void F_080BAF54(u32 position, u32 mode);

/* shows the hand at one of its positions for some frames; 1 once they are over */
u32 F_080BAFF8(u16 index, u16 frames) {
    switch (Tutorial.hand_step) {
        case 0:
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x2B40, ui_hand_cursor, 4, 8);
            Tutorial.hand_step++;
            Tutorial.hand_frames = 0;
            break;
        case 1:
            if (Tutorial.hand_frames++ > frames) {
                Tutorial.hand_step = 0;
                Tutorial.hand_frames = 0;
                return 1;
            }
            F_080BAF54(tutorial_hand_positions[index].position, tutorial_hand_positions[index].mode);
            break;
    }
    return 0;
}
