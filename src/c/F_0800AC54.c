#include "global.h"
#include "structs/DuelState.h"

struct Off0
{
    u8 _pad0[1];
    u8 m1;
};

void F_0800AC54(void) {
    int new_var;
    u16 v0;
    s32 v1;
    new_var = -17;
    switch (DuelState.unk_0_13 - 11) {
        case 0:
            v0 = F_0808D15C();
            v1 = v0;
            break;

        case 1:
            v0 = F_0808D568();
            v1 = v0;
            break;

        case 2:
            v0 = F_0808D648();
            v1 = v0;
            break;

        case 3:
            v0 = F_0808DAA0(1);
            v1 = v0;
            break;

        case 4:
            v0 = F_0808DAA0(0);
            v1 = v0;
            break;

        case 5:
            v0 = F_0808E044();
            v1 = v0;
            break;

        case 6:
            v0 = F_0808D938(0);
            v1 = v0;
            break;

        case 7:
            v0 = F_0808D938(1);
            v1 = v0;
            break;

        case 8:
            v0 = F_0808D9F4();
            v1 = v0;
            break;

        case 9:
            v0 = F_0808E218();
            v1 = v0;
            break;

        case 10:
            v0 = F_0808DE54();
            v1 = v0;
            break;

        case 11:
            v0 = F_0808D728();
            v1 = v0;
            break;

        default:
            v1 = 1;
    }

    if (v1 != 0) {
        ((struct Off0 *)(&DuelState))->m1 = new_var & ((struct Off0 *)(&DuelState))->m1;
    }
}
