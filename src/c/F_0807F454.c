#include "global.h"
#include "structs/FieldView.h"

u32 F_0807F454(u8 a0) {
    u32 result = 0;

    switch (a0) {
        case 0:
        case 1:
            if (FieldView.view != 1) result = 1;
            break;
        case 2:
            if (FieldView.view == 3) result = 2;
            break;
        case 3:
            if (FieldView.view == 1) result = 2;
            break;
        case 4:
        case 5:
            if (FieldView.view != 3) result = 3;
            break;
    }
    if (result != 0) FieldView.moving = 1;
    return result;
}
