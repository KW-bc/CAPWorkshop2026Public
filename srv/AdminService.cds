using {bookshop as db} from '../db/schema';

@path: 'service/AdminService'
service AdminService {

    @odata.draft.enabled
    entity Loans     as
        projection on db.Loans {
            *,
            book.name         as bookTitle,
            customer.fullName as customerName,
            virtual null      as daysUntilDue : Integer // wird NICHT auf der DB gespeichert/berechnet -> Custom Handler
        };

    entity Books     as projection on db.Books;
    entity Authors   as projection on db.Authors;
    entity Customers as projection on db.Customers;
}
