/**
 * After READ auf Loans und Loans.drafts: befüllt das virtuelle Feld daysUntilDue.
 */
export default async function (loans, req) {
  const list = Array.isArray(loans) ? loans : [loans]
  const today = new Date()
  today.setHours(0, 0, 0, 0)

  for (const loan of list) {
    if (!loan) continue
    if (loan.status === 'RETURNED' || !loan.expectedReturn) {
      loan.daysUntilDue = null
      continue
    }
    const due = new Date(loan.expectedReturn)
    due.setHours(0, 0, 0, 0)
    loan.daysUntilDue = Math.round((due - today) / (1000 * 60 * 60 * 24))
  }
}
