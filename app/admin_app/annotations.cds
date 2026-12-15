using AdminService as service from '../../srv/AdminService';

annotate service.Loans with @(
    UI.Identification         : [
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'AdminService.returnBook',
            Label : 'Zurückgeben',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'AdminService.extendLoan',
            Label : 'Verlängern',
        },
    ],
    UI.HeaderInfo             : {
        TypeName      : 'Ausleihe',
        TypeNamePlural: 'Ausleihen',
        Title         : {
            $Type: 'UI.DataField',
            Value: bookTitle,
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: customerName,
        },
    },
    UI.LineItem               : [
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'AdminService.returnBook',
            Label : 'Zurückgeben',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'AdminService.extendLoan',
            Label : 'Verlängern',
        },
        {
            $Type: 'UI.DataField',
            Value: bookTitle,
        },
        {
            $Type: 'UI.DataField',
            Value: customerName,
        },
        {
            $Type: 'UI.DataField',
            Value: loanDate,
        },
        {
            $Type: 'UI.DataField',
            Value: expectedReturn,
        },
        {
            $Type      : 'UI.DataField',
            Value      : status,
            Criticality: (case
                              when status = 'RETURNED' then 3 // grün
                              when status = 'OVERDUE'  then 1 // rot
                              else 0
                          end),
        },
        {
            $Type: 'UI.DataField',
            Value: daysUntilDue,
        },
    ],
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: book_ID,
            },
            {
                $Type: 'UI.DataField',
                Value: customer_ID,
            },
            {
                $Type: 'UI.DataField',
                Value: loanDate,
            },
            {
                $Type: 'UI.DataField',
                Value: expectedReturn,
            },
            {
                $Type: 'UI.DataField',
                Value: returnDate,
            },
            {
                $Type: 'UI.DataField',
                Value: status,
            },
            {
                $Type: 'UI.DataField',
                Value: daysUntilDue,
            },
        ],
    },
    UI.Facets                 : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup',
    }, ],
);

annotate service.Loans with {
    book @Common.Text: book.name
         @Common.TextArrangement: #TextOnly
         @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Books',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: book_ID,
                ValueListProperty: 'ID',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'isbn',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'stock',
            },
        ],
    }
};

annotate service.Loans with {
    customer @Common.Text: customer.fullName
             @Common.TextArrangement: #TextOnly
             @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Customers',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: customer_ID,
                ValueListProperty: 'ID',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'fullName',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'email',
            },
        ],
    }
};

// Nach der Action die geänderten Felder neu laden
annotate service.Loans with actions {
    returnBook @Common.SideEffects: {TargetProperties: [
        'in/returnDate',
        'in/status',
        'in/daysUntilDue'
    ]};
    extendLoan @Common.SideEffects: {TargetProperties: [
        'in/expectedReturn',
        'in/status',
        'in/daysUntilDue'
    ]};
};
