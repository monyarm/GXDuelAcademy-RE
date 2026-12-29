#include "global.h"
#include "game/action.h"

void QueueActionParams(enum Action action, u16 param0, u16 param1) {
    ActionQueue.queue[ActionQueue.count].id = action;
    ActionQueue.queue[ActionQueue.count].params[0] = param0;
    ActionQueue.queue[ActionQueue.count].params[1] = param1;
    ActionQueue.queue[ActionQueue.count].params[2] = 0;
    ActionQueue.lengths[ActionQueue.count] = 3;
    ActionQueue.count++;
}
