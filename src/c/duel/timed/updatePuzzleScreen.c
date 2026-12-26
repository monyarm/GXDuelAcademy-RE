#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

u16 RunPuzzleScreen(void);
void InitPuzzleScreen(void);

/* no code calls it */
u16 UpdatePuzzleScreen(void) {
    switch (SysState.step_1) {
        case 0:
            InitPuzzleScreen();
            SysState.step_1++;
            return 0;
        default:
            return RunPuzzleScreen();
    }
}

/* at each HBlank */
void ScrollLine(void) {
    REG_BG1HOFS = LineScroll[REG_VCOUNT];
}
