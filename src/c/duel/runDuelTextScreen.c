#include "global.h"
#include "structs/DuelState.h"

/* Duel overlay/banner screens selected by DuelState.unk_0_13 (11..22): result,
   attack, chain, phase and surrender messages.  When the active screen handler
   returns nonzero, clear the screen-active flag (byte 1, bit 4). */
void RunDuelTextScreen(void) {
    int active_mask = -17; /* ~0x10: clears bit 4 of DuelState byte 1 */
    u16 handler_result;
    s32 result;

    switch (DuelState.unk_0_13 - 11) {
        case 0: /* win */
            handler_result = F_0808D15C();
            result = handler_result;
            break;
        case 1: /* lose */
            handler_result = F_0808D568();
            result = handler_result;
            break;
        case 2: /* draw */
            handler_result = F_0808D648();
            result = handler_result;
            break;
        case 3: /* duel result banner (player 1) */
            handler_result = F_0808DAA0(1);
            result = handler_result;
            break;
        case 4: /* duel result banner (player 0) */
            handler_result = F_0808DAA0(0);
            result = handler_result;
            break;
        case 5: /* time up */
            handler_result = F_0808E044();
            result = handler_result;
            break;
        case 6: /* direct attack, variant 1 */
            handler_result = F_0808D938(0);
            result = handler_result;
            break;
        case 7: /* direct attack, variant 2 */
            handler_result = F_0808D938(1);
            result = handler_result;
            break;
        case 8: /* chain */
            handler_result = F_0808D9F4();
            result = handler_result;
            break;
        case 9: /* just a moment */
            handler_result = F_0808E218();
            result = handler_result;
            break;
        case 10: /* surrender */
            handler_result = F_0808DE54();
            result = handler_result;
            break;
        case 11: /* duel */
            handler_result = F_0808D728();
            result = handler_result;
            break;
        default:
            result = 1;
    }
    if (result != 0) {
        u8 *state = (u8 *)&DuelState;
        state[1] = active_mask & state[1];
    }
}
