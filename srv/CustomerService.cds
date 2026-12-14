using {bookshop as db} from '../db/schema';

@path: 'service/CustomerService'
service CustomerService {

    entity Books   as
        projection on db.Books {
            *,
            author.fullName as authorName, // Path Expression -> wird zu einem JOIN im SQL
            stock > 0       as available : Boolean // Calculated Field im Service -> wird ebenfalls auf der DB berechnet
        };

    entity Authors as projection on db.Authors;
}
