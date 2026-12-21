#include "global.h"
#include "structs/DuelState.h"

struct DuelStateByte
{
    u8 _pad0[1];
    u8 m1;
};

void F_0800AC54(void) {
    int clear_mask;
    u16 v0;
    s32 result;
    clear_mask = -17;
    switch (DuelState.unk_0_13 - 11) {
        case 0:
            v0 = F_0808D15C();
            result = v0;
            break;
        case 1:
            v0 = F_0808D568();
            result = v0;
            break;
        case 2:
            v0 = F_0808D648();
            result = v0;
            break;
        case 3:
            v0 = F_0808DAA0(1);
            result = v0;
            break;
        case 4:
            v0 = F_0808DAA0(0);
            result = v0;
            break;
        case 5:
            v0 = F_0808E044();
            result = v0;
            break;
        case 6:
            v0 = F_0808D938(0);
            result = v0;
            break;
        case 7:
            v0 = F_0808D938(1);
            result = v0;
            break;
        case 8:
            v0 = F_0808D9F4();
            result = v0;
            break;
        case 9:
            v0 = F_0808E218();
            result = v0;
            break;
        case 10:
            v0 = F_0808DE54();
            result = v0;
            break;
        case 11:
            v0 = F_0808D728();
            result = v0;
            break;
        default:
            result = 1;
    }
    if (result != 0) {
        ((struct DuelStateByte *)(&DuelState))->m1 = clear_mask & ((struct DuelStateByte *)(&DuelState))->m1;
    }
}
