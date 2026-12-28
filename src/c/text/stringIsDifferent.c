#include "global.h"

s32 StringIsDifferent(u8 *first, u8 *second, s32 length) {
    while (length != 0) {
        if (*first++ != *second++) return 1;
        length--;
    }
    return 0;
}
