#include "global.h"
#include "game/action.h"

void QueueAction(enum Action action) {
    ActionQueue.queue[ActionQueue.count].id = action;
    ActionQueue.queue[ActionQueue.count].params[0] = 0;
    ActionQueue.queue[ActionQueue.count].params[1] = 0;
    ActionQueue.queue[ActionQueue.count].params[2] = 0;
    ActionQueue.lengths[ActionQueue.count] = 1;
    ActionQueue.count++;
}
