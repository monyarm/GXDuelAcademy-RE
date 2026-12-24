#ifndef LINK_STATE_H
#define LINK_STATE_H

/* REG_SIOCNT in multi-player mode */
struct SioMulti
{
    u8 baud:2;
    u8 is_child:1;
    u8 connected:1; /* every GBA is ready */
    u8 id:2;
    u8 error:1;
    u8 busy:1;
    u8 unk_1_0:6;
    u8 irq:1;
    u8 unk_1_7:1;
    u8 data[2]; /* REG_SIODATA8 */
};

/* the state of the link cable code (0x080DDxxx..0x080DExxx) */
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
    s32 unk_34C; /* halfwords of the packet received, 10 in all */
    /* the packets of both players: the one being received and the last whole one, which take turns */
    u16 (*unk_350)[12];
    u16 (*unk_354)[12];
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
    u16 (*unk_40C)[12];
    u16 unk_410[2];
    u16 unk_414[2];
    u16 unk_418[2];
    s32 unk_41C;
    u8 unk_420[8];
    u32 unk_428;
    union
    {
        u32 word;
        struct SioMulti multi;
    } sio; /* as it was read last */
    u8 unk_430[2];
    u16 unk_432_0:1;
    u16 unk_432_1:15;
    u16 unk_434;
    u8 unk_436[2];
}; /* size 0x438 */

extern struct LinkState LinkState;

#endif
