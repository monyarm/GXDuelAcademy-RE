#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"

extern struct
{
    u8 unk_0[6];
    u8 unk_6;
    u8 unk_7[3];
    u8 unk_A_0:1;
    u8 unk_A_1:7;
} UnkRam_02028240;
extern const u8 sprites_field_hands_c[];
u16 PlaceToCursor(u32 place);
u8 F_0807F454(u8 row);
u32 F_08080BE8(u32 cursor);
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* draws the hand that points at a place of the field, open or closed (`kind`) */
void DrawPointingHand(u8 kind, u8 player, u8 zone, u8 index, u16 frame) {
    u16 cursor;
    u32 position;
    u16 x, y;
    u8 view;

    switch (kind) {
        case 0:
            F_080E3DA8((u8 *)&OBJ_VRAM + 0x11C0, sprites_field_hands_c + 0x1000 + frame * 128, 4, 4, 16);
            break;
        case 1:
            F_080E3DA8((u8 *)&OBJ_VRAM + 0x11C0, sprites_field_hands_c + 0x1800 + frame * 128, 4, 4, 16);
            break;
    }
    cursor = PlaceToCursor((player & 1) << 7 | (zone & 127) | index << 8);
    view = F_0807F454(cursor >> 8);
    if (view != 0) UnkRam_02028240.unk_6 = view;
    position = F_08080BE8(cursor);
    x = position;
    y = position >> 16;
    if (kind != 0) {
        x -= 24;
        y -= 24;
    }
    if (!(UnkRam_02028240.unk_A_0)) AddOamEntry(x | y << 16, 128, 142);
}
