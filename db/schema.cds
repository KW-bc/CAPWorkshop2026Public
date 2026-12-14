namespace bookshop;

using {
    cuid,
    managed
} from '@sap/cds/common';

entity Books : cuid, managed {
    name        : String(111);
    description : String(1000);
    isbn        : String(13);
    stock       : Integer;
    price       : Decimal(5, 2); // 5 Ziffern gesamt, davon 2 Nachkommastellen -> max. 999.99

    author      : Association to one Authors;
    loans       : Association to many Loans
                      on loans.book = $self;
}

// Wiederverwendbares Aspect für alle Personen
aspect Person {
    firstName   : String(111);
    lastName    : String(111);
    fullName    : String = firstName || ' ' || lastName; // Calculated Element (wird beim Lesen auf der DB berechnet)
    dateOfBirth : Date;
}

entity Authors : cuid, managed, Person {
    description : String(1000);

    books       : Association to many Books
                      on books.author = $self;
}

entity Customers : cuid, managed, Person {
    email   : String(255);
    phone   : String(30);
    address : String(255);

    loans   : Association to many Loans
                  on loans.customer = $self;
}

type LoanStatus : String(20) enum {
    active   = 'ACTIVE';   // gerade ausgeliehen
    returned = 'RETURNED'; // zurückgegeben
    overdue  = 'OVERDUE';  // Rückgabefrist überschritten
}

entity Loans : cuid, managed {
    loanDate       : Date;
    expectedReturn : Date;
    returnDate     : Date;

    // Calculated Element: wird bei jeder Abfrage auf der DB berechnet (CASE im SQL)
    status         : LoanStatus = case
                                      when returnDate     is not null then 'RETURNED'
                                      when expectedReturn <  $now     then 'OVERDUE'
                                      else 'ACTIVE'
                                  end;

    book           : Association to one Books;
    customer       : Association to one Customers;
}
