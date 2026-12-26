#include "global.h"
#include "structs/ShopState.h"

/* The face sheet of a shopkeeper is 12 cells wide: three pairs of eyes and, two rows below, three mouths, for each of
   two expressions; both are 4 by 2 cells. */
#define FACE_CELL(place) *((u8 *)ShopState.face_banks + (place))
#define FACE_TILE(place) ((FACE_CELL(place) + 9) << 12 | (place) + 0x15E)

/* also takes the frames of the blink and of the mouth */
void DrawShopkeeperFace(u16 expression, u16 eye_frame, u16 mouth_frame) {
    u16 *cell = BG_MAP_CELL(1, 14, 3);
    u16 eyes, mouth;
    s32 row, column;

    if (ShopState.sadie && expression == 2) expression = 0;
    eyes = 0;
    switch (expression) {
        case 0:
            if (eye_frame >= 2 && eye_frame <= 5) {
                if (ShopState.sadie) eyes = 8;
                else eyes = 4;
            } else if (ShopState.sadie && (eye_frame == 1 || eye_frame == 6)) eyes = 4;
            mouth = 24;
            break;
        case 1:
            if (ShopState.sadie) {
                eyes = 48;
                mouth = 72;
            } else {
                eyes = 8;
                mouth = 24;
            }
            break;
        case 2:
            eyes = 48;
            if (eye_frame >= 2 && eye_frame <= 5) eyes = 52;
            mouth = 72;
            break;
    }
    if (mouth_frame >= 10 && mouth_frame <= 15) mouth += 8;
    else if (mouth_frame >= 6 && mouth_frame <= 15) mouth += 4;
    for (row = 0; row < 2; row++) {
        for (column = 0; column < 4; column++) {
            cell[0] = FACE_TILE(eyes);
            cell[64] = FACE_TILE(mouth);
            cell++;
            eyes++;
            mouth++;
        }
        cell += 32 - 4;
        eyes += 12 - 4;
        mouth += 12 - 4;
    }
}
