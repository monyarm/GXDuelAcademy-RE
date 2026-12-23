#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"

extern const struct
{
    u32 unk_0;
    u16 unk_4;
    u16 unk_6;
} table_17D70A4[3];
extern u8 UnkRam_030019B0[];

void CallsFastClearMemory(void *dst, u32 size);
void ScrollRoomBackgrounds(void);
void F_080A7D64(void *);
void F_080A17A8(void);
void F_080BD690(s32 index, s32, u32);

/* sets the room screen's backgrounds up */
void SetUpRoomBackgrounds(void) {
    u32 i;

    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(28);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(29);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(30);
    REG_BG3CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(31);
    CallsFastClearMemory((void *)&VRAM, sizeof(VRAM));
    SysState.vblank_callback = ScrollRoomBackgrounds;
    F_080A7D64(UnkRam_030019B0);
    F_080A17A8();
    for (i = 0; i < 3; i++) F_080BD690(i, table_17D70A4[i].unk_4, table_17D70A4[i].unk_0);
}
