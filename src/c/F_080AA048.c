#include "global.h"
#include "structs/ScreenWork.h"

struct Struct0
{
    u16 field_0;
    u8 field_2;
};
void F_080AA048(void) {
    struct Struct0 *v0;
    s32 v1;
    u8 *p0;
    p0 = (u8 *)&ScreenWork;
    if ((240 & p0[2]) == 112) {
        v0 = (struct Struct0 *)((u32)&ScreenWork + 24);
        v1 = 0;
        ObjAnimeSetAnim(v0, v1, 0);
        return;
    } else {
        if ((65527 >> ((u32)(*(u16 *)&ScreenWork << 21) >> 28) & 1) != 0) {
            v0 = (struct Struct0 *)((u32)&ScreenWork + 24);
            v1 = 1;
            ObjAnimeSetAnim(v0, v1, 0);
            return;
        } else {
            ObjAnimeSetAnim((u32)&ScreenWork + 24, 0, 0);
        }
    }
}
