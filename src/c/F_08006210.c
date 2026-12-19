#include "global.h"
#include "structs/DuelFieldState.h"

struct Struct0
{
    u8 field_0;
    u8 _pad0[3];
    u16 field_4;
};
void F_08006210(void) {
    if ((1 & *(u8 *)&DuelFieldState) != 0) {
        F_0800A498();
        F_0809A588();
        F_08097884();
        if ((65 & ((u16 *)&DuelFieldState)[2]) == 0) {
            F_0809937C();
            F_08091F14();
        }
        F_0809970C();
    }
}
