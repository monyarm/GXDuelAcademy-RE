#include "global.h"
#include "structs/MapMenu.h"
#include "structs/ActionQueue.h"
#include "structs/DuelEngine.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
s32 RunAction(void);
void F_0801F4C0(void);
void QueueDuelCommandOneArg(u16 command, u16 arg);

/* runs the action the other side of a link duel sent; 0 when it is done */
s32 RunReceivedAction(void) {
    switch (DuelEngine.action_step) {
        case 0:
            LoadDataInWordChuncks(&ActionQueue.current, &DuelEngine.action, sizeof(ActionQueue.current));
            ActionQueue.running = 1;
            ActionQueue.step = 0;
            ActionQueue.unk_90F_5 = 0;
            DuelEngine.action_step++;
            return 1;
        case 1:
            RunAction();
            if (ActionQueue.running < 0) return 1;
            DuelEngine.action_step++;
            return 1;
        default:
            switch (ActionQueue.current.id & 0xFFF) {
                case 12:
                case 41:
                case 42:
                case 43:
                    F_0801F4C0();
                    break;
            }
            QueueDuelCommandOneArg(0xF043, DuelEngine.action.id);
            DuelEngine.unk_350_1 = 0;
            return 0;
    }
}
