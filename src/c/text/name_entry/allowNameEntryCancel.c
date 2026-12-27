#include "global.h"
#include "structs/ScreenWork.h"

s32 AllowNameEntryCancel(void) {
    /* allows cancelling name entry: NameEntryScreen.may_cancel */
    return *(u8 *)&ScreenWork |= 1;
}
