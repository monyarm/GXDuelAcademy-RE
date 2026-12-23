#include "global.h"
#include "structs/DuelFieldState.h"

void BgResetOffsets(void);
void LoadFieldLayout0(void);
void LoadFieldLayout1(void);
void LoadFieldLayout2(void);

/* loads the duel field in the layout in use */
void LoadFieldLayout(void) {
    BgResetOffsets();
    switch (DuelFieldState.layout) {
        case 0:
            LoadFieldLayout0();
            break;
        case 1:
            LoadFieldLayout1();
            break;
        case 2:
            LoadFieldLayout2();
            break;
    }
}
