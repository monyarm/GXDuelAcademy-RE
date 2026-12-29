#include "global.h"
#include "game/half_size_card.h"

extern const u16 card_palettes[][64];

void LoadDimmedExamMark(u16 right, u16 *tiles, u16 color, u16 is_obj);
void MakeGrayLevels(u16 *dst, const u16 *src, u32 count, u32 level);

#define GRAY_LEVEL(pixel) levels[(pixel) & 0xFF]

/* LoadExamCard in a dimmed gray, with the 32 colors of LoadGrayColors */
void LoadDimmedExamCard(s32 card, u16 *tiles, u16 color, u16 is_obj) {
    u16 levels[64];
    u32 number = CardIdToNumber(card);
    HALF_SIZE_CARD_LOCALS(CardIdToNumber(card), tiles);
    const u16 *palette = card_palettes[number];

    switch (card) {
        case 0:
            LoadDimmedExamMark(1, tiles, color, is_obj);
            break;
        case 1:
            LoadDimmedExamMark(0, tiles, color, is_obj);
            break;
        default:
            MakeGrayLevels(levels, palette, 64, 12);
            DRAW_HALF_SIZE_CARD(color, is_obj, GRAY_LEVEL)
            break;
    }
}
