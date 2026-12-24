#include "global.h"
#include "game/duel.h"

/* `stamp` is a place of field_stamps.json's map "a" */
void DrawStampA(u8 side, u16 stamp, u8 palette);
void ClearStampA(u8 side, u16 stamp);

#define STAMP(number, palette)                           \
    if (state & 0x80) DrawStampA(side, number, palette); \
    else ClearStampA(side, number)
#define FRAME_PALETTE (frame == CARD_FRAME_TOKEN ? 0 : (frame + 1) << 4)

/* a card in the first field mode, or an empty place. `state` as in game/field.h */
void DrawFieldCellA(u8 place, u8 row, u8 state) {
    s32 column = place;
    u8 mirrored;
    s32 bits = state;
    u8 frame = (u8)bits >> 4 & 7;
    u8 pile_height = (state >> 2) & 3;
    u8 defense = (state >> 1) & 1;
    u8 face_up = state & 1;
    u8 side = row >> 1;

    if (row > 1) {
        if (8 - column >= 0) mirrored = 8 - column;
        else mirrored = column - 8;
        column = mirrored;
    }
    switch (((row & 2) >> 1) ^ (row & 1)) {
        case 0:
            switch (column) {
                case 1:
                    STAMP(pile_height + 15, 0x30);
                    break;
                case 7:
                    STAMP(face_up * 3 + pile_height, FRAME_PALETTE);
                    break;
                default:
                    STAMP((u16)(column + face_up * 5 + 38), FRAME_PALETTE);
                    break;
            }
            break;
        case 1:
            switch (column) {
                case 1:
                    STAMP(face_up + 18, 0x50);
                    break;
                case 7:
                    STAMP(pile_height + 6, FRAME_PALETTE);
                    break;
                case 8:
                    STAMP(face_up * 3 + 9 + pile_height, FRAME_PALETTE);
                    break;
                default:
                    if (frame == CARD_FRAME_CLOSED_ZONE) {
                        STAMP((u16)(column + 48), 0);
                    } else {
                        STAMP((u16)(face_up * 5 + 20 + defense * 10 + column - 2), FRAME_PALETTE);
                    }
                    break;
            }
            break;
    }
}
