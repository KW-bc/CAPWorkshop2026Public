using AdminService from '../../AdminService';

annotate AdminService.Loans with {
    book           @mandatory;
    customer       @mandatory;
    loanDate       @mandatory;
    expectedReturn @mandatory  @assert: (case
                                             when expectedReturn < loanDate
                                                  then 'Die Rückgabe muss nach dem Ausleihdatum liegen.'
                                        end);
};
