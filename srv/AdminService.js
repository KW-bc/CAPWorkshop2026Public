import cds from '@sap/cds'

export class AdminService extends cds.ApplicationService { init() {

  const { Loans, Books, Authors, Customers } = cds.entities('AdminService')

  this.before (['CREATE', 'UPDATE'], Loans, async (req) => {
    console.log('Before CREATE/UPDATE Loans', req.data)
  })
  // Loans.drafts: damit der Handler auch im Bearbeitungsmodus (Draft) durchlaufen wird
  this.after ('READ', [Loans, Loans.drafts], async (loans, req) => {
    console.log('After READ Loans', loans)
  })
  this.before (['CREATE', 'UPDATE'], Books, async (req) => {
    console.log('Before CREATE/UPDATE Books', req.data)
  })
  this.after ('READ', Books, async (books, req) => {
    console.log('After READ Books', books)
  })
  this.before (['CREATE', 'UPDATE'], Authors, async (req) => {
    console.log('Before CREATE/UPDATE Authors', req.data)
  })
  this.after ('READ', Authors, async (authors, req) => {
    console.log('After READ Authors', authors)
  })
  this.before (['CREATE', 'UPDATE'], Customers, async (req) => {
    console.log('Before CREATE/UPDATE Customers', req.data)
  })
  this.after ('READ', Customers, async (customers, req) => {
    console.log('After READ Customers', customers)
  })


  return super.init()
}}
