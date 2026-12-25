#include "global.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

void DrawPrice(u32 points);
void DrawShopRowCursor(u16 row);
void DrawMoneyBox(u16 shown);
void DrawBasketInfo(void);
void F_080D76A4(void);
void DrawPackFigures(u16 pack);
void DrawPackOffer(u16 pack);
void DrawPackArt(u32 x, u32 y, u16 index, u32);
void GetPackPercent(u16 pack);

static inline void DrawRisingPack(void) {
    if (ShopState.turn_direction) {
        u32 y = ShopState.text_box_offset + 48;

        if (y > 80) y = 80;
        DrawPackOffer(ShopState.pack);
        DrawPackArt(32, y, ShopState.pack_place, 100);
    }
}

void DrawShopStepSprites(void) {
    if (ShopState.points_shown) DrawPrice(SaveData.duel_points);
    switch (ShopState.substep) {
        case 4:
        case 5:
        case 8:
        case 10:
        case 11:
        case 12:
            DrawShopRowCursor(ShopState.yes_no_choice);
            break;
        case 6:
            DrawRisingPack();
            break;
        case 7:
            DrawMoneyBox(ShopState.slide_position);
            DrawBasketInfo();
            F_080D76A4();
            DrawPackFigures(ShopState.pack);
            break;
        case 1:
            if (ShopState.next_substep == 9) DrawRisingPack();
            break;
        case 9:
            GetPackPercent(ShopState.pack);
            DrawPackOffer(ShopState.pack);
            DrawPackArt(32, 48, ShopState.pack_place, 100);
            break;
    }
}
