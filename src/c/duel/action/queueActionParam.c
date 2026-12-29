#include "global.h"
#include "game/action.h"

void QueueActionParam(Action16 action, u16 param) {
    ActionQueue.queue[ActionQueue.count].id = action;
    ActionQueue.queue[ActionQueue.count].params[0] = param;
    ActionQueue.queue[ActionQueue.count].params[1] = 0;
    ActionQueue.queue[ActionQueue.count].params[2] = 0;
    ActionQueue.lengths[ActionQueue.count] = 2;
    ActionQueue.count++;
}
