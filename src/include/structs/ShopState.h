#ifndef SHOP_STATE_H
#define SHOP_STATE_H

/* how the wheel of four packs turns */
enum ShopTurnDirection
{
    SHOP_TURN_IDLE,
    SHOP_TURN_PREVIOUS, /* to the pack before the chosen one */
    SHOP_TURN_NEXT,     /* to the pack after the chosen one */
};

struct ShopState
{
    u32 basket_price;
    u16 basket_count;  /* packs, at most 99 */
    u16 basket[49];    /* copies of each pack in the basket */
    u32 packs_on_sale; /* a bit per pack, 32 to 63 in the second */
    u32 packs_on_sale_2;
    u8 single_pack:1;
    u8 pack:6; /* the one shown */
    u32 unk_70_7:6;
    u16 yes_no_choice:4 __attribute__((packed));    /* 0 yes, 1 no */
    u8 pack_place:2;                                /* its place on the wheel of four */
    u32 pack_names_width:6;                         /* tiles the widest pack name needs, and 2 */
    u8 turn_direction:2;                            /* enum ShopTurnDirection */
    u16 text_box_offset:10 __attribute__((packed)); /* lines the box is below its place */
    u16 pack_opened:10; /* share of the shown pack's cards the player has, in 0.1% */
    u16 unk_74_15:1;
    u8 slide:2; /* 0 out, 1 moving in, 2 in, 3 moving out (SlideShopWindow) */
    u16 slide_position:8 __attribute__((packed));
    u8 unk_77_2:2;
    u8 text_box_moving:1;
    u8 points_shown:1;
    u8 unk_77_6:2;
    u8 face_banks[48][2]; /* the palette bank of each cell of the keeper's face */
    u8 sadie:1;           /* on Saturdays Sadie is behind the counter, not Dorothy */
    u8 expression:4;
    u8 blinking:1;
    u8 speaking:1;
    u8 unk_D8_7:1;
    u8 unk_D9[1];
    u16 blink_timer;
    u8 eye_frame;
    u8 mouth_frame;
    u8 substep;
    u8 step;
    u8 text_box_step;
    u8 next_step; /* after the current one is left */
    u8 next_substep;
    u8 unk_E3[1];
    u8 unk_E4_0:1;
    u8 unk_E4_1:2;
    u8 unk_E4_3:5;
    u8 unk_E5[1];
    u8 unk_E6_0:5;
    u8 unk_E6_5:3;
    u8 unk_E7_0:3;
    u8 unk_E7_3:5;
    u8 unk_E8_0:5;
    u8 unk_E8_5:3;
    u8 unk_E9[2];
    u8 unk_EB;
    u8 unk_EC[4];
    u32 unk_F0_0:9;
    u32 unk_F0_9:13;
    u32 unk_F0_22:10;
    u8 unk_F4[0xC8];
    u16 unk_1BC_0:5;
    u16 unk_1BC_5:1;
    u16 unk_1BC_6:1;
    u16 unk_1BC_7:1;
    u8 unk_1BD;
    u8 unk_1BE[4];
    u8 unk_1C2;
    u8 unk_1C3[0xD];
    u32 unk_1D0_0:11;
    u32 unk_1D0_11:8;
    u32 unk_1D0_19:13;
    u8 unk_1D4_0:3;
    u8 unk_1D4_3:5;
    u8 unk_1D5[1];
    u16 unk_1D6_0:1;
    u16 unk_1D6_1:15;
    u16 unk_1D8_0:1;
    u16 unk_1D8_1:15;
    u8 unk_1DA[0x164A];
    u16 unk_1824;
    u16 unk_1826;
    u8 unk_1828[4];
    u16 unk_182C;
    u16 unk_182E;
    u16 unk_1830;
    u8 unk_1832[0x5E];
    u8 unk_1890;
    u8 unk_1891[1];
    u16 unk_1892;
    u32 unk_1894_0:9;
    u32 unk_1894_9:8;
    u32 unk_1894_17:15;
    u8 unk_1898_0:1;
    u8 unk_1898_1:7;
    u8 unk_1899[1];
    u16 unk_189A;
    u8 unk_189C;
    u8 unk_189D;
    u8 unk_189E[0x14];
    u8 unk_18B2_0:7;
    u8 unk_18B2_7:1;
    u8 unk_18B3;
    u8 unk_18B4[0x1340];
    u16 unk_2BF4;
    u8 unk_2BF6[2];
};
ASSERT_SIZE(ShopState, 0x2BF8);

extern struct ShopState ShopState;

#endif
