#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

u16 PlaceToCursor(u32 place);
u32 GetFieldCursorPosition(u16 cursor);

/* draws an arrow that bobs up and down over each of the places to choose from */
void DrawPlacesToChoose(void) {
    s32 i;

    for (i = 0; i < DuelFieldState.unk_62; i++) {
        u32 position = GetFieldCursorPosition(PlaceToCursor(DuelFieldState.places[i]));
        u32 x = (u16)position;
        u16 y = position >> 16;
        s32 bounce = SysState.frame_count >> 2;

        bounce &= 3;
        x -= 4;
        bounce -= 12;
        AddOamEntry(x | (y + bounce) << 16, 64, 200);
    }
}
