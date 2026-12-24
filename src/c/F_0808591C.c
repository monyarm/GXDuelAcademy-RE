#include "global.h"
#include "game/duel.h"
#include "structs/CardDetailScreen.h"

/* a location of a Token: the card's screen shows a Token */
void F_0808591C(u16 location) {
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) CardDetailScreen.is_token = 1;
}
