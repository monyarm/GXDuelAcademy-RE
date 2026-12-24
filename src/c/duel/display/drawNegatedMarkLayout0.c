#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldPosition.h"

extern const struct FieldPosition field_positions_6[][9];
extern const u8 sprites_field_hands[];
u32 F_08008CF4(void); /* the cursor's place */
u32 GetCardAtPlace(u16 place);
u16 TestCardFlagAt(u32 location, u32 flag);
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* draws the "no" sign over the card under the cursor if it is negated */
void DrawNegatedMarkLayout0(void) {
    u16 place = F_08008CF4();
    s32 zone = place & 127;
    s32 location = GetCardAtPlace(place);

    if (zone > 10) return;
    if (location == LOCATION_NONE) return;
    if (!LOCATION_CARD(location).face_up) return;
    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        s32 x, y;
        u32 side = (place & 128) >> 7;

        F_080E3DA8((u8 *)&OBJ_VRAM + 0x43C0, sprites_field_hands + (68 - side * 4) * 32, 2, 4, 16);
        x = field_positions_6[DuelFieldState.unk_29 - 1][DuelFieldState.unk_28].x;
        y = field_positions_6[DuelFieldState.unk_29 - 1][DuelFieldState.unk_28].y;
        AddOamEntry((x - 8) | (y - 8) << 16, OBJ_16x32, OBJ_TILE(0x21E, 1, 0));
        AddOamEntry((x + 8) | (y - 8) << 16, OBJ_16x32 | OBJ_FLIP_X | OBJ_FLIP_Y, OBJ_TILE(0x21E, 1, 0));
    }
}
