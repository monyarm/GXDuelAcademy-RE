#include "global.h"
#include "structs/ScreenWork.h"

void AllowNameEntryCancel(void) {
    NAME_ENTRY_SCREEN->may_cancel = 1;
}
