#include "global.h"

void QueueUnlinkCardWithTemporaryLinks(u16 location) {
    QueueActionParam(77, location);
}
