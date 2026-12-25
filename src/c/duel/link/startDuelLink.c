#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/LinkQueue.h"
#include "structs/SysState.h"

extern struct LinkQueue DuelLinkQueue;
s32 DispatchDuelCommands(void);
void StartLinkQueue(struct LinkQueue *queue, void (*handler)(void), void (*frame_callback)(void));

/* opens the link for a duel or a card trade */
void StartDuelLink(void) {
    FastClearMemory(&DuelEngine, sizeof(DuelEngine));
    StartLinkQueue(&DuelLinkQueue, (void (*)(void))DispatchDuelCommands, NULL);
#if !REGION_JP
    DUEL_FIELD->select.link_lost = 0;
#endif
    SysState.duel_linked = 1;
}
