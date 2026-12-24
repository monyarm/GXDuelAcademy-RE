#include "global.h"
#include "event_ids.h"
#include "flags.h"

void ClearFlag(u16 flag);

/* lets the planner put a yearly event into the calendar again, now that it starts */
void ClearEventPlanned(u32 event) {
    switch (event) {
        case EVENT_FESTIVAL:
            ClearFlag(FLAG_FESTIVAL_PLANNED);
            break;
        case EVENT_CHRISTMAS:
            ClearFlag(FLAG_CHRISTMAS_PLANNED);
            break;
        case EVENT_NEW_YEAR:
            ClearFlag(FLAG_NEW_YEAR_PLANNED);
            break;
        case EVENT_VALENTINE_SIGNUP:
            ClearFlag(FLAG_VALENTINE_PLANNED);
            break;
        case EVENT_REVERSE_VALENTINE:
            ClearFlag(FLAG_REVERSE_VALENTINE_PLANNED);
            break;
    }
}
