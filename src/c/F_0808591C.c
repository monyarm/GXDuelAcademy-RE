#include "global.h"
#include "structs/CardDetailScreen.h"

/* a location of a Token: the card's screen shows a Token */
void F_0808591C(u16 location) {
    if ((u16)((location & 127) - 100) <= 26) CardDetailScreen.is_token = 1;
}
