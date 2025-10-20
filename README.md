## Secret Santa

A secret santa Android application

> I still need to make an apk.

**There is no problem of people picking themselves.**
the extraction is done by creating a list of numbers in order (the same number of the partecipants) and randomizind that.
Once is shuffled people are picked in order to choose their successor.

ex.
[0, 1, 2, 3, 4, 5, 6]
Shuffle
[2, 5, 1, 3, 4, 6, 0]
[a->c, b->d, c->f, d->e, e->g, f->b, g->a]

the person in position 2 needs to gifr the person in position 5,
the person in position 5 needs to gifr the person in position 1 and so on.

if you wanted to have different sized loops of people you could just add a randomizer who splits the first big array in smaller segments and reiterate this algorythm on the smaller portions.

> I dunno if anyone is going to read this. Peace!
