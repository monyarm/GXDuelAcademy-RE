#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

u16 F_0807DC64(void);
u16 F_0807BB34(void);
u16 F_080809C4(void);
u16 F_0808E964(void);
u16 F_0808E404(void);

s32 F_08099C20(void) {
    u32 kind = DuelState.screen_param;

    if (kind <= 7) {
        switch (DuelFieldState.layout) {
            case 0:
                return F_0807DC64();
            case 1:
                return F_0807BB34();
            case 2:
                return F_080809C4();
        }
    } else {
        switch (kind) {
            case 8:
            case 9:
                return F_0808E964();
            case 10:
                return F_0808E404();
        }
    }
    return 1;
}
