using AdminService from '../../AdminService';

// Änderungen an diesen Feldern werden protokolliert (Plugin @cap-js/change-tracking)
annotate AdminService.Loans with {
    loanDate       @changelog;
    expectedReturn @changelog;
    returnDate     @changelog;
};
