#include "global.h"
#include "flags.h"

void ClearFlag(u16 flag);

/* lets the planner put a yearly event into the calendar again, now that it starts */
void ClearEventPlanned(u32 event) {
    switch (event) {
        case 683:
            ClearFlag(FLAG_FESTIVAL_PLANNED);
            break;
        case 704:
            ClearFlag(FLAG_CHRISTMAS_PLANNED);
            break;
        case 710:
            ClearFlag(FLAG_NEW_YEAR_PLANNED);
            break;
        case 1142:
            ClearFlag(FLAG_VALENTINE_PLANNED);
            break;
        case 1193:
            ClearFlag(FLAG_REVERSE_VALENTINE_PLANNED);
            break;
    }
}
