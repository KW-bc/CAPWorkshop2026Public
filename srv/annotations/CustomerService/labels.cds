using CustomerService from '../../CustomerService';

annotate CustomerService.Books with {
    name        @title: 'Titel';
    description @title: 'Beschreibung';
    isbn        @title: 'ISBN-13';
    stock       @title: 'Auf Lager';
    price       @title: 'Preis in €';
    author      @title: 'Autor';
    authorName  @title: 'Autor';
    available   @title: 'Verfügbar';
};
