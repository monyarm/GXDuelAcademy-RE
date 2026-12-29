#include "global.h"
#include "game/half_size_card.h"

void LoadExamMark(u16 right, u16 *tiles, u16 color, u16 is_obj);
void LoadCardPictureColors(s32 picture, s32 color, u16 for_objects);

#define SAME_COLOR(pixel) (pixel)

/* a card's picture at half its size, or the mark of right (0) or wrong (1); its colors start at `color` */
void LoadExamCard(s32 card, u16 *tiles, u16 color, u16 is_obj) {
    HALF_SIZE_CARD_LOCALS(CardIdToNumber(card), tiles);

    switch (card) {
        case 0:
            LoadExamMark(1, tiles, color, is_obj);
            break;
        case 1:
            LoadExamMark(0, tiles, color, is_obj);
            break;
        default:
            DRAW_HALF_SIZE_CARD(color, is_obj, SAME_COLOR)
            break;
    }
    LoadCardPictureColors(card, color, is_obj);
}
