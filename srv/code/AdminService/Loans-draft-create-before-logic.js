/**
 * Before CREATE auf Loans.drafts: Default-Werte beim Anlegen.
 * loanDate = heute, expectedReturn = loanDate + 14 Tage (nur wenn nicht schon gesetzt).
 */
export default async function (req) {
  if (!req.data.loanDate) {
    req.data.loanDate = new Date().toISOString().substring(0, 10)
  }
  if (!req.data.expectedReturn) {
    const due = new Date(req.data.loanDate)
    due.setDate(due.getDate() + 14)
    req.data.expectedReturn = due.toISOString().substring(0, 10)
  }
}
