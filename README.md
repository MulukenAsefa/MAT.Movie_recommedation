# 🎬 Movie Recommendation System

A rule-based Movie Recommendation System developed in **SWI-Prolog** with the **XPCE GUI** library. The system recommends movies based on **age**, **genre**, and **language** using Prolog facts and logical inference rules.

## Technologies

- **Language:** Prolog (SWI-Prolog)
- **GUI Library:** XPCE
- **Programming Paradigm:** Logic Programming / Rule-Based System

## Features

- Graphical User Interface (GUI)
- Rule-based recommendation engine
- Age restriction filtering
- Genre and language filtering
- Displays movie title and release year

## Knowledge Base

Each movie is represented as a Prolog fact:

```prolog
movie(Title, Genre, Language, Year, MinimumAge).
```

Example:

```prolog
movie('The Dark Knight', action, english, 2008, 18).
```

## Recommendation Rule

Movies are recommended only when:

- User age ≥ minimum required age
- Selected genre matches (or `any`)
- Selected language matches (or `any`)

The recommendation logic is implemented using Prolog predicates and `findall/3` for result retrieval.

## Running the Project

```prolog
?- [movie_recommendation_sys].
?- start.
```

## Author

**Muluken Assefa**  
B.Sc. in Information Technology
