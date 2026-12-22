#include "global.h"
#include "structs/RoomState.h"
void F_080E67A4(void);
struct O
{
    u8 pad[0x154];
    u8 a:1;
    u8 b:1;
    u8 c:5;
    u8 d:1;
};
u32 F_0809FA8C(void) {
    F_080E67A4();
    RoomState.unk_12 = 30;
    ((struct O *)&RoomState)->b = 0;
    ((struct O *)&RoomState)->d = 0;
    return 1;
}
