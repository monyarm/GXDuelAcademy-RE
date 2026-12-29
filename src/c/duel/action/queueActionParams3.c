#include "global.h"
#include "game/action.h"

void QueueActionParams3(enum Action action, u16 param0, u16 param1, u16 param2) {
    ActionQueue.queue[ActionQueue.count].id = action;
    ActionQueue.queue[ActionQueue.count].params[0] = param0;
    ActionQueue.queue[ActionQueue.count].params[1] = param1;
    ActionQueue.queue[ActionQueue.count].params[2] = param2;
    ActionQueue.lengths[ActionQueue.count] = 4;
    ActionQueue.count++;
}
