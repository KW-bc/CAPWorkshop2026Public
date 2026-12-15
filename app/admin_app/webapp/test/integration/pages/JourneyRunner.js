sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"adminapp/test/integration/pages/LoansList",
	"adminapp/test/integration/pages/LoansObjectPage"
], function (JourneyRunner, LoansList, LoansObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('adminapp') + '/test/flpSandbox.html#adminapp-tile',
        pages: {
			onTheLoansList: LoansList,
			onTheLoansObjectPage: LoansObjectPage
        },
        async: true
    });

    return runner;
});

