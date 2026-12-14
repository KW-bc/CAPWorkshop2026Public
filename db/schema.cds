namespace bookshop;

entity Books {
    key ID          : UUID;
        name        : String;
        description : String;
        isbn        : String;
        stock       : Integer;
        price       : Decimal;
        author      : Association to one Authors;
}

entity Authors {
    key ID          : UUID;
        firstName   : String;
        lastName    : String;
        dateOfBirth : Date;
        description : String;

        books       : Association to many Books
                          on books.author = $self;
}

entity Customers {
    key ID        : UUID;
        firstName : String;
        lastName  : String;
        email     : String;
        phone     : String;
        address   : String;

        loans     : Association to many Loans
                        on loans.customer = $self;
}

entity Loans {
    key ID             : UUID;
        loanDate       : Date;
        expectedReturn : Date;
        returnDate     : Date;

        book           : Association to one Books;
        customer       : Association to one Customers;
}
