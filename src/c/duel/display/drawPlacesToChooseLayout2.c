#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0[6];
    u8 unk_6;
} UnkRam_02028240;
u16 PlaceToCursor(u32 place);
u32 F_08080BE8(u16 cursor);

/* draws the arrows over the places to choose from */
void DrawPlacesToChooseLayout2(void) {
    s32 i;

    for (i = 0; i < DuelFieldState.unk_62; i++) {
        u16 place = DuelFieldState.places[i];
        u32 position = F_08080BE8(PlaceToCursor(place));
        u16 x = position;
        s32 y = position >> 16;
        u16 bounce = SysState.frame_count >> 2 & 3;

        switch (UnkRam_02028240.unk_6) {
            case 1:
                if (place & 128) break;
                AddOamEntry((x - 7) | (y - 12 + bounce) << 16, 64, 0x4C8);
                break;
            case 2:
                if ((u8)place == 133) break;
                if ((place & 127) == 5) y += 32;
                AddOamEntry((x - 7) | (y - 12 + bounce) << 16, 64, 0x4C8);
                break;
            case 3:
                if (place & 128) AddOamEntry((x - 7) | (y - 12 + bounce) << 16, 64, 0x4C8);
                break;
        }
    }
}
