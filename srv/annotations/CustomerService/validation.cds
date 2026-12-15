using CustomerService from '../../CustomerService';

annotate CustomerService.Books with {
    name  @mandatory;
    isbn  @mandatory  @assert.format: '^[0-9]{13}$';
    price @mandatory  @assert       : (case
                                           when price <= 0
                                                then 'Der Preis muss größer als 0 sein.'
                                       end);
};
