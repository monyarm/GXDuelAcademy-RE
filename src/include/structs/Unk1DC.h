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
    u8 unk_0[0x51C];
    void *unk_51C[4]; /* unk_52C of them in use */
    u16 unk_52C;
    u8 unk_52E[2];
    struct ObjWindowPiece *unk_530[3];
    u16 unk_53C;
};

#endif
