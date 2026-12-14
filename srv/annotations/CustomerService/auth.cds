using CustomerService from '../../CustomerService';

annotate CustomerService with @requires: 'authenticated-user';
