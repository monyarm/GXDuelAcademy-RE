#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void UploadLayers(void);

void ExamVBlank(void) {
    struct ExamScreen *screen = SysState.exam_screen;

    if (screen->owns_vblank) UploadLayers();
    REG_BG0HOFS = screen->scroll_x;
    REG_BG0VOFS = screen->scroll_y;
}
