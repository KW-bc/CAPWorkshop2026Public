/**
 * Bound Action extendLoan auf Loans: verschiebt expectedReturn um "days" Tage.
 */
export default async function (req) {
  const { days } = req.data
  if (!(days > 0)) return req.error(400, 'Bitte eine Anzahl Tage größer als 0 angeben.')

  const loan = await SELECT.one.from(req.subject)
  if (loan.returnDate) return req.error(400, 'Das Buch wurde bereits zurückgegeben.')

  const due = new Date(loan.expectedReturn)
  due.setDate(due.getDate() + days)
  const newDate = due.toISOString().substring(0, 10)
  await UPDATE(req.subject).with({ expectedReturn: newDate })
  req.info(`Die Ausleihe wurde um ${days} Tage bis ${newDate} verlängert.`)
}
