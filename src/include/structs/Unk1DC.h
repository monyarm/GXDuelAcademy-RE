#ifndef UNK_1DC_H
#define UNK_1DC_H

struct ObjWindowPiece
{
    u8 unk_0[12];
    u16 flags;
};

/* what SysState.unk_1DC points at in the screens at 0x080A4000..0x080A8000 */
struct Unk1DC
{
    u8 unk_0[0x12];
    u16 unk_12;
    u16 unk_14;
    u8 unk_16[6];
    u16 unk_1C;
    u8 unk_1E[0x4A6];
    u16 unk_4C4;
    u16 unk_4C6;
    u8 unk_4C8[0xC];
    void *unk_4D4[2];
    u8 unk_4DC[0x24];
    void *unk_500[7];
    struct ObjWindowPiece *unk_51C[4]; /* unk_52C of them in use */
    u16 unk_52C;
    u8 unk_52E[2];
    struct ObjWindowPiece *unk_530[3];
    u16 unk_53C;
    u16 unk_53E;
    u32 unk_540;
    u8 unk_544_0:2;
    u8 unk_544_2:1;
    u8 unk_544_3:1;
    u8 unk_544_4:1;
    u8 unk_544_5:3;
    u8 unk_545[3];
}; /* size 0x548 */

#endif
