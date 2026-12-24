#include "global.h"
#include "structs/DuelState.h"

void StartDuelScreenState(u32 state, u32, u32, u32);
void LoadDataInWordChuncks(void *dst, void *src, u32 size);

void StartCardPositionScreen(struct CardPosition *from, struct CardPosition *to) {
    if (from) LoadDataInWordChuncks(&DuelState.screen_from, from, sizeof(struct CardPosition));
    if (to) LoadDataInWordChuncks(&DuelState.screen_to, to, sizeof(struct CardPosition));
    StartDuelScreenState(DuelState.screen_state, 0, 0, 0);
}
