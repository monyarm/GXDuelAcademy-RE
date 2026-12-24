#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"

extern const u8 *const exam_ui_palettes_table[];
extern const u8 card_palettes[][128];

u16 CardIdToNumber(u16);
void CopyData(void *, const void *, u32);

/* loads the 64 colors of a card's picture (0 and 1: of an exam picture) */
void LoadCardPictureColors(s32 picture, s32 color, u16 for_objects) {
    const u8 *palette;

    switch (picture) {
        default:
            palette = card_palettes[CardIdToNumber(picture)];
            break;
        case 0:
            palette = exam_ui_palettes_table[7];
            break;
        case 1:
            palette = exam_ui_palettes_table[8];
            break;
    }
    if (for_objects == 1) CopyData((u16 *)&OBJ_PLTT + color, palette, 128);
    else CopyData((u16 *)&PLTT + color, palette, 128);
}
