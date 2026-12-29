#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

/* asks a player at once (SetTargetSelectRequest with its arguments), count: up to 8 */
void ApplyTargetSelectRequest(u32 player, enum TargetRequest request, const u16 *args, s32 count) {
    if (count > 8) count = 8;
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = request;
    LoadDataInWordChuncks(DUEL_FIELD->select.request_args, args, count * 2);
    FlushTargetSelectRequest();
}
