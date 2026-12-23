#include "global.h"
#include "structs/ActionQueue.h"

void ProcessCardActions(void);
void FastClearMemory(void *dst, s32 size);

void CleanupCardActions(void) {
    if (ActionQueue.move_count != 0) ProcessCardActions();
    ActionQueue.move_count = 0;
    FastClearMemory(ActionQueue.moved_cards, sizeof(ActionQueue.moved_cards));
}
