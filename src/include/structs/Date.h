#ifndef DATE_H
#define DATE_H

/* a day of the school calendar, as a date and (DateToDays) as a number of days */
struct Date
{
    u16 year:6;
    u16 month:4;
    u16 day:6;
    u16 unused_2; /* old_agbcc pads the struct to 4 bytes */
};

#endif
