#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"

void ClearTextBoxOnBg3(void);
void CardPileBackgroundLoad(void *map, u32 bank, u32 tile, u32 x, u32 y, const void *scene);
extern const u8 scene_text_background[];

static inline u8 TextBoxStep(void) {
    return ShopState.text_box_step;
}

/* 1 at the end */
s32 MoveShopTextBoxIn(void) {
    switch (TextBoxStep()) {
        case 0:
            ShopState.text_box_offset = 64;
            ShopState.text_box_moving = 1;
            REG_IME = 0;
            REG_IE |= IE_HBLANK;
            REG_IME = 1;
            CardPileBackgroundLoad(BG_MAP(3), 3, 0x180, 1, 0xB0, scene_text_background);
            ShopState.text_box_step++;
            break;
        case 1:
            ShopState.text_box_step++;
            break;
        case 2:
            if (ShopState.text_box_offset <= 4u) {
                ClearTextBoxOnBg3();
                CardPileBackgroundLoad(BG_MAP(2), 2, 0x180, 1, 0xB0, scene_text_background);
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                REG_IME = 1;
                REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG2) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BG3VOFS = 0;
                ShopState.text_box_offset = 0;
                ShopState.turn_direction = SHOP_TURN_IDLE;
                ShopState.text_box_step = 0;
                ShopState.text_box_moving = 0;
                return 1;
            }
            ShopState.text_box_offset -= 4;
            break;
    }
    return 0;
}
