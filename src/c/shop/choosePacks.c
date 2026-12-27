#include "global.h"
#include "audio_ids.h"
#include "structs/PackHeader.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

s32 SlideShopWindow(void);
s32 TurnShopPackWheel(void);
void PlaySfx(u32 sound);
u16 NextOpenPack(u32 pack, u32 back);
void RenderCardPackLayoutType2(u16 pack, u32 place);
void PulseChosenPalette(u16 chosen);
void ClearPackFigures(void);
void ClearPackTexts(void);
u32 GetOwnedShareOfPack(u32 pack);

#define CAN_ADD_PACK()                                                               \
    (ShopState.basket[ShopState.pack] + 1 <= SaveData.packs[ShopState.pack].stock && \
     ShopState.basket_count + 1 <= SHOP_BASKET_MAX &&                                             \
     pack_headers[ShopState.pack].price + ShopState.basket_price <= SaveData.duel_points)
#define ADD_PACK()                      \
    ShopState.basket[ShopState.pack]++; \
    ShopState.basket_count++;           \
    ShopState.basket_price += pack_headers[ShopState.pack].price
#define REMOVE_PACK()                   \
    ShopState.basket[ShopState.pack]--; \
    ShopState.basket_count--;           \
    ShopState.basket_price -= pack_headers[ShopState.pack].price

/* The pack that comes into view on the other side is drawn at the place opposite the shown one, which is out of sight */
#define TURN(back, direction)                                                                               \
    u16 pack = NextOpenPack(ShopState.pack, back);                                                          \
    if (pack != ShopState.pack) {                                                                           \
        ShopState.next_pack = pack;                                                                         \
        RenderCardPackLayoutType2(NextOpenPack(ShopState.next_pack, back), (ShopState.pack_place + 2) & 3); \
        PulseChosenPalette(4);                                                                              \
        ShopState.turn_direction = direction;                                                               \
        ShopState.text_box_offset = 0;                                                                      \
        PlaySfx(SOUND_CURSOR);                                                                              \
        return 0;                                                                                           \
    }

/* L and R empty and fill the basket with the shown pack, a copy a frame */
s32 ChoosePacks(void) {
    SlideShopWindow();
    if (TurnShopPackWheel()) return 0;
    if (ShopState.emptying) {
        if (ShopState.basket[ShopState.pack] != 0) {
            REMOVE_PACK();
            PlaySfx(SOUND_CURSOR);
            return 0;
        }
        ShopState.emptying = 0;
    }
    if (ShopState.filling) {
        if (CAN_ADD_PACK()) {
            ADD_PACK();
            PlaySfx(SOUND_CURSOR);
            return 0;
        }
        ShopState.filling = 0;
    }
    if (SysState.keys_pressed & KEY_L) {
        if (ShopState.basket[ShopState.pack] != 0) ShopState.emptying = 1;
        else PlaySfx(SOUND_ERROR);
    }
    if (SysState.keys_pressed & KEY_R) {
        if (CAN_ADD_PACK()) ShopState.filling = 1;
        else PlaySfx(SOUND_ERROR);
    }
    if (SysState.keys_pressed & KEY_UP) {
        TURN(1, SHOP_TURN_PREVIOUS)
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        TURN(0, SHOP_TURN_NEXT)
    }
    if (SysState.keys_pressed & KEY_LEFT) {
        if (ShopState.basket[ShopState.pack] != 0) {
            REMOVE_PACK();
            PlaySfx(SOUND_CURSOR);
        } else PlaySfx(SOUND_ERROR);
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        if (CAN_ADD_PACK()) {
            ADD_PACK();
            PlaySfx(SOUND_CURSOR);
        } else PlaySfx(SOUND_ERROR);
    }
    if (SysState.keys_pressed & KEY_SELECT) {
        switch (ShopState.slide) {
            case SHOP_WINDOW_COMES:
            case SHOP_WINDOW_SHOWN:
                ShopState.slide = SHOP_WINDOW_GOES;
                break;
            default:
                ShopState.slide = SHOP_WINDOW_COMES;
                break;
        }
        PlaySfx(SOUND_CONFIRM);
    }
    if (SysState.keys_pressed & KEY_START) {
        ShopState.text_box_step = 0;
        ShopState.turn_direction = SHOP_TURN_PREVIOUS;
        PulseChosenPalette(4);
        ClearPackFigures();
        ShopState.pack_opened = GetOwnedShareOfPack(ShopState.pack);
        ShopState.text_box_offset = 64;
        ShopState.substep = SHOP_NEXT_TALK;
        ShopState.next_substep = SHOP_PACK_DETAILS;
        PlaySfx(SOUND_CONFIRM);
    }
    if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        ClearPackTexts();
        ShopState.text_box_step = 0;
        ShopState.substep = SHOP_NEXT_TALK;
        ShopState.next_substep = SHOP_ASK_STOP_BUYING;
        PlaySfx(SOUND_CANCEL);
    } else if (SysState.keys_pressed & KEY_A) {
        if (ShopState.basket_count == 0) {
            if (CAN_ADD_PACK()) {
                ShopState.buying_shown = 1;
            } else {
                PlaySfx(SOUND_ERROR);
                return 0;
            }
        }
        PlaySfx(SOUND_CONFIRM);
        ClearPackTexts();
        ShopState.substep = SHOP_NEXT_TALK;
        ShopState.next_substep = SHOP_ASK_BUY;
        PlaySfx(SOUND_CONFIRM);
    }
    return 0;
}
