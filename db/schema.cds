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
