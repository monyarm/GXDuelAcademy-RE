#ifndef SHOP_STATE_H
#define SHOP_STATE_H

struct ShopState
{
    u32 unk_0;
    u16 unk_4;
    u16 basket[49]; /* copies of each pack in the basket */
    u32 unk_68;
    u32 unk_6C;
    u8 unk_70_0:1; /* only one pack is on sale */
    u8 pack:6;     /* the one shown */
    u32 unk_70_7:6;
    u16 yes_no_choice:4 __attribute__((packed)); /* 0 yes, 1 no */
    u8 pack_place:2;                             /* its place on the wheel of four */
    u32 pack_names_width:6;                      /* tiles the widest pack name needs, and 2 */
    u8 unk_70_25:2;
    u16 unk_70_27:10 __attribute__((packed));
    u16 unk_74_5:10;
    u16 unk_74_15:1;
    u8 slide:2; /* 0 out, 1 moving in, 2 in, 3 moving out (F_080D8898) */
    u16 slide_position:8 __attribute__((packed));
    u8 unk_77_2:2;
    u8 unk_77_4:1;
    u8 unk_77_5:1;
    u8 unk_77_6:2;
    u8 unk_78;
    u8 unk_79;
    u8 unk_7A[0x32];
    u8 unk_AC;
    u8 unk_AD[0x17];
    u8 unk_C4_0:1;
    u8 unk_C4_1:7;
    u8 unk_C5[0x13];
    u8 sadie:1; /* on Saturdays Sadie is behind the counter, not Dorothy */
    u8 unk_D8_1:4;
    u8 unk_D8_5:1;
    u8 unk_D8_6:1;
    u8 unk_D8_7:1;
    u8 unk_D9[1];
    u16 unk_DA;
    u8 unk_DC;
    u8 unk_DD;
    u8 substep;
    u8 step;
    u8 unk_E0;
    u8 unk_E1;
    u8 unk_E2;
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
}; /* size 0x2BF8 */

extern struct ShopState ShopState;

#endif
