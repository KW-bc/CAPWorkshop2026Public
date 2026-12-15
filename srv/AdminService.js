import cds from '@sap/cds'
import Loans_Draft_Create_Before_Logic from './code/AdminService/Loans-draft-create-before-logic.js'
import Loans_Read_After_Logic from './code/AdminService/Loans-read-after-logic.js'
import Loans_ReturnBook_On_Logic from './code/AdminService/Loans-returnBook-on-logic.js'
import Loans_ExtendLoan_On_Logic from './code/AdminService/Loans-extendLoan-on-logic.js'

export class AdminService extends cds.ApplicationService { init() {

  const { Loans, Books, Authors, Customers } = cds.entities('AdminService')

  this.before (['CREATE', 'UPDATE'], Loans, async (req) => {
    console.log('Before CREATE/UPDATE Loans', req.data)
  })

  // Referenz: Default-Werte beim Anlegen
  // "Erstellen" in Fiori legt zuerst einen Entwurf an -> CREATE auf Loans.drafts
  this.before ('CREATE', Loans.drafts, async (req) => await Loans_Draft_Create_Before_Logic(req))

  // Loans.drafts: damit der Handler auch im Bearbeitungsmodus (Draft) durchlaufen wird
  this.after ('READ', [Loans, Loans.drafts], async (loans, req) => await Loans_Read_After_Logic(loans, req))
  // Actions
  this.on ('returnBook', Loans, async (req) => await Loans_ReturnBook_On_Logic(req))
  this.on ('extendLoan', Loans, async (req) => await Loans_ExtendLoan_On_Logic(req))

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
