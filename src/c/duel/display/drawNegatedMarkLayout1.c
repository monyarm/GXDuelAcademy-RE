#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

extern const u8 sprites_field_hands_a[];
u32 F_08008CF4(void); /* the cursor's place */
u32 GetCardAtPlace(u16 place);
u32 GetFieldCursorPosition(u16 cursor);
u16 TestCardFlagAt(u32 location, u32 flag);
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* draws the "no" sign over the card under the cursor if it is negated */
void DrawNegatedMarkLayout1(void) {
    u16 place = F_08008CF4();
    s32 location = GetCardAtPlace(place);

    if ((place & 127) > 10u) return;
    if (location == LOCATION_NONE) return;
    if (!LOCATION_CARD(location).face_up) return;
    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        u32 position;
        u16 x, y;

        F_080E3DA8((u8 *)&OBJ_VRAM + 0x43C0, sprites_field_hands_a + 0x800, 2, 4, 16);
        position = GetFieldCursorPosition(DuelFieldState.unk_28 | DuelFieldState.unk_29 << 8);
        x = position;
        y = position >> 16;
        AddOamEntry((x - 12) | (y - 11) << 16, OBJ_16x32, OBJ_TILE(0x21E, 1, 0));
        AddOamEntry((x + 4) | (y - 11) << 16, OBJ_16x32 | OBJ_FLIP_X | OBJ_FLIP_Y, OBJ_TILE(0x21E, 1, 0));
    }
}
