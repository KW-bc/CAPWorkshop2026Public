using CustomerService as service from '../../srv/CustomerService';

annotate service.Books with @(
    UI.HeaderInfo                 : {
        TypeName      : 'Buch',
        TypeNamePlural: 'Bücher',
        Title         : {
            $Type: 'UI.DataField',
            Value: name,
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: authorName,
        },
    },
    UI.FieldGroup #GeneratedGroup : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: name,
            },
            {
                $Type: 'UI.DataField',
                Value: author_ID,
            },
            {
                $Type: 'UI.DataField',
                Value: description,
            },
            {
                $Type: 'UI.DataField',
                Value: isbn,
            },
            {
                $Type: 'UI.DataField',
                Value: price,
            },
            {
                $Type: 'UI.DataField',
                Value: stock,
            },
            {
                $Type: 'UI.DataField',
                Value: available,
            },
        ],
    },
    UI.Facets                     : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup',
    }, ],
    UI.LineItem                   : [
        {
            $Type: 'UI.DataField',
            Value: name,
        },
        {
            $Type: 'UI.DataField',
            Value: authorName,
        },
        {
            $Type: 'UI.DataField',
            Value: price,
        },
        {
            $Type      : 'UI.DataField',
            Value      : stock,
            Criticality: (case
                              when stock = 0 then 1 // rot
                              when stock < 5 then 2 // gelb
                              else 3                // grün
                          end),
        },
        {
            $Type: 'UI.DataField',
            Value: available,
        },
    ],
);

annotate service.Books with {
    author @Common.Text: author.fullName
           @Common.TextArrangement: #TextOnly
           @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Authors',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: author_ID,
                ValueListProperty: 'ID',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'fullName',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'dateOfBirth',
            },
        ],
    }
};
