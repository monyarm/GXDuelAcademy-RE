#ifndef TILE_MOVIE_H
#define TILE_MOVIE_H

struct TileMovie
{
    const u16 *file;
    const u16 *position;
    u16 tile; /* its first in the OBJ tiles */
    u16 frame_count;
    u16 frame;
    u16 picture_count;
    u16 piece_count;
};

/* the value at the movie's position, which moves on */
static inline u16 NextHalfword(struct TileMovie *movie) {
    u16 value = *movie->position;

    movie->position++;
    return value;
}

void StartTileMovie(struct TileMovie *movie);

#endif
