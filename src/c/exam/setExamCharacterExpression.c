#include "global.h"
#include "structs/SysState.h"
void SetLayerExpression(u32, u32, u32);
void SetExamCharacterExpression(u32 a0) {
    u8 *base = (u8 *)SysState.exam_screen;
    if (*(u16 *)(base + 28) != 0) SetLayerExpression(0, (u16)a0, *(u32 *)(base + 0x540));
}
