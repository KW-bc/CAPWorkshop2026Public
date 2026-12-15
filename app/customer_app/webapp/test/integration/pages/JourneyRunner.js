sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"customerapp/test/integration/pages/BooksList",
	"customerapp/test/integration/pages/BooksObjectPage"
], function (JourneyRunner, BooksList, BooksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('customerapp') + '/test/flpSandbox.html#customerapp-tile',
        pages: {
			onTheBooksList: BooksList,
			onTheBooksObjectPage: BooksObjectPage
        },
        async: true
    });

    return runner;
});

