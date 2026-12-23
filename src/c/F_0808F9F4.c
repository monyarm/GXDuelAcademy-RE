#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"

void F_0808F9F4(u16 a) {
    switch (a) {
        case 1:
        case 2:
        case 3:
        case 4:
            PlaySfx(13);
            break;
        case 7:
        case 8:
            PlaySfx(12);
            break;
    }
}
