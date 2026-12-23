#ifndef LINK_STATE_H
#define LINK_STATE_H

/* the state of the link cable code (0x080DDxxx..0x080DExxx); fields unk_<offset>[_<bit>] until named */
struct LinkState
{
    u32 *unk_0; /* these two are cleared when the link ends (F_080DDD10) */
    u32 *unk_4;
    u16 unk_8;
    u8 unk_A[0x102];
    u16 unk_10C;
    u8 unk_10E[0xA6];
    u16 unk_1B4_0:6;
    u16 unk_1B4_6:8;
    u16 unk_1B4_14:2;
    u8 unk_1B6[1];
    u8 unk_1B7_0:6;
    u8 unk_1B7_6:2;
    u16 unk_1B8_0:6;
    u16 unk_1B8_6:8;
    u16 unk_1B8_14:2;
    u8 unk_1BA[0xA];
    u8 unk_1C4;
    u8 unk_1C5[0x173];
    u8 unk_338;
    u8 unk_339[1];
    u8 unk_33A;
    u8 unk_33B[3];
    u8 unk_33E;
    u8 unk_33F;
    u8 unk_340;
    u8 unk_341;
    u16 unk_342;
    u8 unk_344;
    u8 unk_345[1];
    u16 unk_346;
    u8 unk_348[4];
    u32 unk_34C;
    u32 unk_350;
    u32 unk_354;
    u32 unk_358;
    struct
    {
        u16 unk_0;
        u16 checksum; /* the complement of the sum of the first 10 halfwords, itself taken as 0 (F_080DDD58) */
        u16 data[12];
    } packet;
    u8 unk_378[0x8C];
    u32 unk_404;
    u32 unk_408;
    u32 unk_40C;
    u16 unk_410;
    u8 unk_412[2];
    u16 unk_414;
    u8 unk_416[2];
    u16 unk_418;
    u8 unk_41A[2];
    u32 unk_41C;
    u8 unk_420[8];
    u32 unk_428;
    u32 unk_42C_0:2;
    u32 unk_42C_2:1;
    u32 unk_42C_3:29;
    u8 unk_430[2];
    u16 unk_432_0:1;
    u16 unk_432_1:15;
    u16 unk_434;
    u8 unk_436[2];
}; /* size 0x438 */

extern struct LinkState LinkState;

#endif
