#include "global.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

void F_080D7354(u32 points);
void F_080D7284(u16 row);
void DrawMoneyBox(u16 shown);
void F_080D73A4(void);
void F_080D76A4(void);
void DrawPackFigures(u16 pack);
void F_080D7620(u16 pack);
void F_080D7978(u32 x, u32 y, u16 index, u32);
void F_080D7584(u16 pack);

static inline void DrawRisingPack(void) {
    if (ShopState.unk_70_25) {
        u32 y = ShopState.text_box_offset + 48;

        if (y > 80) y = 80;
        F_080D7620(ShopState.pack);
        F_080D7978(32, y, ShopState.pack_place, 100);
    }
}

/* draws the sprites of the shop's step */
void DrawShopStepSprites(void) {
    if (ShopState.points_shown) F_080D7354(SaveData.duel_points);
    switch (ShopState.substep) {
        case 4:
        case 5:
        case 8:
        case 10:
        case 11:
        case 12:
            F_080D7284(ShopState.yes_no_choice);
            break;
        case 6:
            DrawRisingPack();
            break;
        case 7:
            DrawMoneyBox(ShopState.slide_position);
            F_080D73A4();
            F_080D76A4();
            DrawPackFigures(ShopState.pack);
            break;
        case 1:
            if (ShopState.next_substep == 9) DrawRisingPack();
            break;
        case 9:
            F_080D7584(ShopState.pack);
            F_080D7620(ShopState.pack);
            F_080D7978(32, 48, ShopState.pack_place, 100);
            break;
    }
}
