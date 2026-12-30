#include "global.h"
#include "structs/Announcement.h"

void DuelistAnnouncingMove(u16 player, u16 kind, const char *text, u16 card, u16 other);

void AnnounceMove(const struct Announcement *line) {
    DuelistAnnouncingMove(line->speaker, line->expression, line->text, line->card, line->other);
}
