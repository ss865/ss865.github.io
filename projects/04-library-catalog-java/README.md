# Library Catalog System (Java)

A menu-driven library catalog that manages **books, CDs and DVDs**, with search, add and remove operations and CSV import and export.

**Tools:** Java  **Skills:** object-oriented design (inheritance, polymorphism), file I/O, input validation

## Design
```
LibraryItem (title, year)
├── Book  (author, ISBN)
├── CD    (artist, number of tracks)
└── DVD   (director, duration)
```
`Driver` holds the catalog as a list of `LibraryItem`s and uses `instanceof` to filter by type and to write the type-specific columns when exporting.

## Features
1. View the full catalog, or only books, CDs or DVDs
2. Search by title
3. Add or remove items
4. **Export** the catalog to `output.csv`
5. **Import** new items in bulk from `Library.csv`

## Run it
```bash
cd src
javac *.java
java Driver
```
