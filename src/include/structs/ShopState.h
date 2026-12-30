#ifndef SHOP_STATE_H
#define SHOP_STATE_H

#define SHOP_BASKET_MAX       99
#define SHOPKEEPER_FACE_CELLS 48

#include "packs.h"

/* how the wheel of four packs turns */
enum ShopTurnDirection
{
    SHOP_TURN_IDLE,
    SHOP_TURN_PREVIOUS, /* to the pack before the chosen one */
    SHOP_TURN_NEXT,     /* to the pack after the chosen one */
} __attribute__((packed));

/* ShopState.slide: the window with the money and the basket (SlideShopWindow) */
enum ShopWindowState
{
    SHOP_WINDOW_HIDDEN,
    SHOP_WINDOW_COMES,
    SHOP_WINDOW_SHOWN,
    SHOP_WINDOW_GOES,
} __attribute__((packed));

/* ShopState.step, in shop_steps */
enum ShopStep
{
    SHOP_STEP_START,
    SHOP_STEP_FADE_IN,
    SHOP_STEP_COUNTER,
    SHOP_STEP_FADE_OUT,
    SHOP_STEP_LEAVE_PART,
    SHOP_STEP_OPEN_PACKS = 6,
    SHOP_STEP_PASSWORD_MACHINE = 8,
};
typedef enum ShopStep ShopStep8 __attribute__((mode(QI)));

/* ShopState.substep at the counter (RunShopCounter) */
enum ShopSubstep
{
    SHOP_WIPE_IN,
    SHOP_NEXT_TALK, /* the text box comes in and the keeper says what next_substep needs */
    SHOP_GREET,
    SHOP_TALK, /* until the text is read, then next_substep */
    SHOP_MENU,
    SHOP_ASK_LEAVE,
    SHOP_SHOW_PACKS,
    SHOP_CHOOSE_PACKS,
    SHOP_ASK_STOP_BUYING,
    SHOP_PACK_DETAILS,
    SHOP_ASK_BUY,
    SHOP_ASK_ANYTHING_ELSE,
    SHOP_SOLD_OUT_MENU,
    SHOP_SAY_GOODBYE,
    SHOP_HIDE_TEXT, /* then next_substep, or leaves */
};
typedef enum ShopSubstep ShopSubstep8 __attribute__((mode(QI)));

/* what ShopYesNoKeys returns */
enum ShopAnswer
{
    SHOP_YES,
    SHOP_NO,
    SHOP_NO_ANSWER_YET,
};

/* what LoadShopScreen shows */
enum ShopScreen
{
    SHOP_SCREEN_COUNTER,
    SHOP_SCREEN_ENTERED, /* the keeper comes in (SHOP_WIPE_IN) */
    SHOP_SCREEN_PACKS,
};
typedef enum ShopScreen ShopScreen16 __attribute__((mode(HI)));

struct ShopState
{
    u32 basket_price;
    u16 basket_count;           /* packs, at most 99 */
    u16 basket[PACK_COUNT + 1]; /* copies of each pack in the basket */
    u32 packs_on_sale;          /* a bit per pack, 32 to 63 in the second */
    u32 packs_on_sale_2;
    u8 single_pack:1;
    u8 pack:6;                                   /* the one shown */
    u16 next_pack:6 __attribute__((packed));     /* the one shown when the wheel has turned */
    u16 yes_no_choice:4 __attribute__((packed)); /* 0 yes, 1 no */
    u8 pack_place:2;                             /* its place on the wheel of four */
    u32 pack_names_width:6;                      /* tiles the widest pack name needs, and 2 */
    enum ShopTurnDirection turn_direction:2;
    u16 text_box_offset:10 __attribute__((packed)); /* lines the box is below its place */
    u16 pack_opened:10; /* share of the shown pack's cards the player has, in 0.1% */
    u16 buying_shown:1; /* the basket is empty: the shown pack is to be bought */
    enum ShopWindowState slide:2;
    u16 slide_position:8 __attribute__((packed));
    u8 filling:1;  /* a copy of the shown pack goes into the basket each frame (R) */
    u8 emptying:1; /* or out of it (L) */
    u8 text_box_moving:1;
    u8 points_shown:1;
    u8 unused_77_6:2;
    u8 face_banks[SHOPKEEPER_FACE_CELLS][2]; /* the palette bank of each cell of the keeper's face */
    u8 sadie:1;                              /* on Saturdays Sadie is behind the counter, not Dorothy */
    u8 expression:4;
    u8 blinking:1;
    u8 speaking:1;
    u8 unused_D8_7:1;
    u8 unused_D9[1];
    u16 blink_timer;
    u8 eye_frame;
    u8 mouth_frame;
    u8 substep;
    u8 step;
    u8 text_box_step;
    ShopStep8 next_step; /* after the current one is left */
    ShopSubstep8 next_substep;
    u8 unused_E3[1];
    u8 unused_E4_0:1;
    u8 unused_E4_1:2;
    u8 unused_E4_3:5;
    u8 unused_E5[1];
    u8 unused_E6_0:5;
    u8 unused_E6_5:3;
    u8 unused_E7_0:3;
    u8 unused_E7_3:5;
    u8 unused_E8_0:5;
    u8 unused_E8_5:3;
    u8 unused_E9[2];
    u8 unused_EB;
    u8 unused_EC[4];
    u32 unused_F0_0:9;
    u32 unused_F0_9:13;
    u32 unused_F0_22:10;
    u8 unused_F4[0xC8];
    u16 unused_1BC_0:5;
    u16 unused_1BC_5:1;
    u16 unused_1BC_6:1;
    u16 unused_1BC_7:1;
    u8 unused_1BD;
    u8 unused_1BE[4];
    u8 unused_1C2;
    u8 unused_1C3[0xD];
    u32 unused_1D0_0:11;
    u32 unused_1D0_11:8;
    u32 unused_1D0_19:13;
    u8 unused_1D4_0:3;
    u8 unused_1D4_3:5;
    u8 unused_1D5[1];
    u16 unused_1D6_0:1;
    u16 unused_1D6_1:15;
    u16 unused_1D8_0:1;
    u16 unused_1D8_1:15;
    u8 unused_1DA[0x164A];
    u16 unused_1824;
    u16 unused_1826;
    u8 unused_1828[4];
    u16 unused_182C;
    u16 unused_182E;
    u16 unused_1830;
    u8 unused_1832[0x5E];
    u8 unused_1890;
    u8 unused_1891[1];
    u16 unused_1892;
    u32 unused_1894_0:9;
    u32 unused_1894_9:8;
    u32 unused_1894_17:15;
    u8 unused_1898_0:1;
    u8 unused_1898_1:7;
    u8 unused_1899[1];
    u16 unused_189A;
    u8 unused_189C;
    u8 unused_189D;
    u8 unused_189E[0x14];
    u8 unused_18B2_0:7;
    u8 unused_18B2_7:1;
    u8 unused_18B3;
    u8 unused_18B4[0x1340];
    u16 unused_2BF4;
    u8 unused_2BF6[2];
};
ASSERT_SIZE(ShopState, 0x2BF8);

extern struct ShopState ShopState;

#endif
