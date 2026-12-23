#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

extern struct
{
    u8 unk_0[6];
    u8 unk_6;
} UnkRam_02028240;
extern const u8 sprites_field_hands_c[];
u16 F_08008CF4(void);
s32 GetCardAtPlace(u16 place);
u16 TestCardFlagAt(u32 location, u32 flag);
u32 F_08080BE8(u32 cursor);
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* draws the hand over the card under the cursor if it can be picked, in the duel's other field layout */
void F_080816A8(void) {
    s32 place = F_08008CF4();
    s32 location = GetCardAtPlace(place);

    switch (UnkRam_02028240.unk_6) {
        case 2:
            break;
        case 1:
            if ((u16)place & 128) return;
            break;
        case 3:
            if (!((u16)place & 128)) return;
            break;
    }
    if ((place & 127) > 10u) return;
    if (location == LOCATION_NONE) return;
    if (!LOCATION_CARD(location).face_up) return;
    if (TestCardFlagAt(location, CARD_FLAG_UNK_31)) {
        u32 position;
        u16 x, y;

        F_080E3DA8((u8 *)&OBJ_VRAM + 0x43C0, sprites_field_hands_c + 0x800, 2, 4, 16);
        position = F_08080BE8(DuelFieldState.unk_28 | DuelFieldState.unk_29 << 8);
        x = position;
        y = position >> 16;
        AddOamEntry((x - 16) | (y - 8) << 16, 0x8080, 0x61E);
        AddOamEntry(x | (y - 8) << 16, 0x80B0, 0x61E);
    }
}
