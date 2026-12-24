#include "global.h"
#include "game/duel.h"
#include "structs/CardDetailScreen.h"

void ShowTokenAt(u16 location) {
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) CardDetailScreen.is_token = 1;
}
