#include "global.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

void DrawPrice(u32 points);
void DrawShopRowCursor(u16 row);
void DrawMoneyBox(u16 shown);
void DrawBasketInfo(void);
void DrawPackWheelArrows(void);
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
        case SHOP_MENU:
        case SHOP_ASK_LEAVE:
        case SHOP_ASK_STOP_BUYING:
        case SHOP_ASK_BUY:
        case SHOP_ASK_ANYTHING_ELSE:
        case SHOP_SOLD_OUT_MENU:
            DrawShopRowCursor(ShopState.yes_no_choice);
            break;
        case SHOP_SHOW_PACKS:
            DrawRisingPack();
            break;
        case SHOP_CHOOSE_PACKS:
            DrawMoneyBox(ShopState.slide_position);
            DrawBasketInfo();
            DrawPackWheelArrows();
            DrawPackFigures(ShopState.pack);
            break;
        case SHOP_NEXT_TALK:
            if (ShopState.next_substep == SHOP_PACK_DETAILS) DrawRisingPack();
            break;
        case SHOP_PACK_DETAILS:
            GetPackPercent(ShopState.pack);
            DrawPackOffer(ShopState.pack);
            DrawPackArt(32, 48, ShopState.pack_place, 100);
            break;
    }
}
