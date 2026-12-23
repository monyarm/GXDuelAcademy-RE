#include "global.h"
#include "structs/ScreenWork.h"
u16 F_080D57A8(void);
u16 F_080D57D8(void);
u16 F_080D6110(void);
u16 F_080D6174(void);
u16 F_080D61A0(void);

s32 F_080D61D4(void) {
    switch (ScreenWork.unk_10_12) {
        case 0:
            if (F_080D57A8()) ScreenWork.unk_10_12 = 1;
            break;
        case 1:
            if (F_080D57D8()) ScreenWork.unk_10_12 = 2;
            break;
        case 2:
            if (F_080D6110()) ScreenWork.unk_10_12 = 3;
            break;
        case 3:
            if (F_080D6174()) ScreenWork.unk_10_12 = 4;
            break;
        case 4:
            if (F_080D61A0()) return 1;
            break;
    }
    return 0;
}
