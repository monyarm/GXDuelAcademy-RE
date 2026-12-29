#include "global.h"
#include "structs/RoomDialog.h"

void DialogFormatSetup(u32 text, u32 position, u32 size);
void DialogSetWindow(u32 alignment);

s32 EventDialogReserve(void) {
    RoomDialog.background_x = 0;
    RoomDialog.background_y = 0;
    RoomDialog.open = 1;
    DialogFormatSetup(0, 0xB00, 0x91E);
    DialogSetWindow(0);
    return 1;
}
