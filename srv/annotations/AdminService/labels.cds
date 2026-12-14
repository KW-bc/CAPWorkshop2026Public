using AdminService from '../../AdminService';

annotate AdminService.Loans with {
    book           @title: 'Buch';
    bookTitle      @title: 'Buchtitel';
    customer       @title: 'Kunde';
    customerName   @title: 'Kunde';
    loanDate       @title: 'Ausgeliehen am';
    expectedReturn @title: 'Rückgabe bis';
    returnDate     @title: 'Zurückgegeben am';
    status         @title: 'Status';
    daysUntilDue   @title: 'Tage bis Rückgabe';
};
