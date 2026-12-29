#include "global.h"
#include "yearly_events.h"

void ClearFlag(Flag16 flag);

/* lets the planner put a yearly event into the calendar again, now that it starts */
void ClearEventPlanned(u32 event) {
    switch (event) { CLEAR_PLANNED_CASES }
}
