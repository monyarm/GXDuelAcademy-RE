#include "global.h"

extern u32 OBJ_VRAM;
extern u32 ui_hand_cursor;

void F_080BAF38(void) {
    F_080E3D74((u32)&OBJ_VRAM + 11072, &ui_hand_cursor, 4, 8);
}
