                         /*  Movie Recommendation System  */

:- use_module(library(pce)).


% 1. Data base


% Action
movie('The Dark Knight', action, english, 2008, 18).
movie('Semeyawi feres', action, amharic, 2015, 18).
movie('Crouching Tiger Hidden Dragon', action, korean, 2000, 18).
movie('RRR', action, turkey, 2022, 18).
movie('Gladiator', action,italian , 2000, 18).
movie('John Wick', action, english, 2014, 18).

% Drama
movie('The Shawshank Redemption', drama, english, 1994, 18).
movie('Parasite', drama, korean, 2019, 15).
movie('Life is Beautiful', drama, english, 1997, 12).
movie('12 Angry Men', drama, italian, 1957, 0).
movie('lamba', drama, amharic, 2006, 18).

% Scientific
movie('Inception', scifi, english, 2010, 18).
movie('Sostegnaw ayn', scifi, amharic, 2004, 10).
movie('Dark', scifi, italian, 2017, 16).
movie('The Matrix', scifi, english, 1999, 15).

% love story
movie('Five feet apart', lovestory , english, 2010, 18).
movie('bulsi yurum ', lovestory , turkey, 2014, 10).
movie('after', lovestory , english, 2017, 16).
movie('kiyaye', lovestory , amharic, 2012, 15).
movie('The Matrix', lovestory , korean, 1999, 15).


% Animation
movie('Spirited Away', animation, italian, 2001, 0).
movie('The Lion King', animation, english, 1994, 0).
movie('Coco', animation, english, 2017, 0).
movie('Your Name', animation, korean, 2016, 0).
movie('frozen', animation, english, 1995, 0).







% 2. Logic


match_movie(UserAge, UserGenre, UserLang, Title, Year) :-
    movie(Title, MovieGenre, MovieLang, Year, MinAge),
    (UserGenre == 'any' ; MovieGenre == UserGenre),
    (UserLang == 'any'  ; MovieLang == UserLang),
    UserAge >= MinAge.


% 3. GUI

start :-
    % 1. Create Window
    new(D, dialog('Movie Recommendation system')),

    % 2. Age Input
    send(D, append, new(_, label(text, 'Enter Age:'))),
    send(D, append, new(AgeItem, text_item(age, '18'))),

    % 3. Genre Menu
    send(D, append, new(_, label(text, 'Select Genre:'))),
    send(D, append, new(GenreMenu, menu(genre, cycle))),
    send_list(GenreMenu, append, [any, action, drama, scifi, lovestory, animation]),

    % 4. Language Menu
   send(D, append, new(_, label(text, 'Select Language:'))),
    send(D, append, new(LangMenu, menu(language, cycle))),
    send_list(LangMenu, append, [any, english, korean, italian, turkey, amharic]),

    % 5. Create the Results Box
    send(D, append, new(ResultList, list_browser)),
    send(ResultList, size, size(50, 10)),
    send(ResultList, label, 'Recommended Movies:'),

    % 6. Button
    send(D, append, button('Find Movies',
        message(@prolog, show_results,
                AgeItem?selection,
                GenreMenu?selection,
                LangMenu?selection,
                ResultList))),
    % 7. Open Window
    send(D, open).



% Logic to fill the results box
show_results(AgeText, Genre, Lang, ResultList) :-

    send(ResultList, clear),
    (   atom_number(AgeText, Age) -> true ; Age = 0 ),
    findall(
        movie(Title, Year),
        match_movie(Age, Genre, Lang, Title, Year),
        Movies
    ),
    (   Movies == []
    ->  send(ResultList, append, 'No movie found that match to your criteria.')
    ;   fill_list(Movies, ResultList)
    ).


fill_list([], _).
fill_list([movie(Title, Year)|T], ResultList) :-
    format(atom(Line), '~w (~w)', [Title, Year]),
    send(ResultList, append, Line),
    fill_list(T, ResultList).


















































