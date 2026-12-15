using {bookshop as db} from '../db/schema';

@path: 'service/AdminService'
service AdminService {

    @odata.draft.enabled
    entity Loans     as
        projection on db.Loans {
            *,
            book.name         as bookTitle,
            customer.fullName as customerName
        };

    entity Books     as projection on db.Books;
    entity Authors   as projection on db.Authors;
    entity Customers as projection on db.Customers;
}
