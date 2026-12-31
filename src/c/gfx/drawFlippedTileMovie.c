#include "global.h"
#include "structs/TileMovie.h"
#include "game/tile_movie.h"

/* DrawTileMovieAtPoint, mirrored with `flip` */
void DrawFlippedTileMovie(u32 place, struct TileMovie *movie, u16 advance, u16 flip) {
    s16 x = LOW_HALF(place);
    u16 y = HIGH_HALF(place);
    const u16 *position = movie->position;
    s32 i;

    if (movie->frame >= movie->frame_count) {
        StartTileMovie(movie);
        return;
    }
    REG_DISPCNT |= DISPCNT_OBJ_1D;
    movie->piece_count = ReadHalfword(&position);
    for (i = 0; i < movie->piece_count; i++) {
        u16 picture = ReadHalfword(&position);

        ReadHalfword(&position);
        ReadHalfword(&position);
        OAM_OBJECT(i).is_8bpp = 0;
        OAM_OBJECT(i).x = x;
        OAM_OBJECT(i).y = y;
        SHOW_MOVIE_PICTURE(i, movie, picture);
        OAM_OBJECT(i).shape = 0;
        OAM_OBJECT(i).flip_x = flip;
        SET_MOVIE_PICTURE_SIZE(i, movie, picture);
    }
    if (advance) {
        movie->position = position;
        movie->frame++;
    }
}
