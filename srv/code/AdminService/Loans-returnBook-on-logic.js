/**
 * Bound Action returnBook auf Loans: setzt das Rückgabedatum auf heute.
 */
export default async function (req) {
  // req.subject zeigt auf die Ausleihe, auf der die Action aufgerufen wurde
  const loan = await SELECT.one.from(req.subject)
  if (loan.returnDate) return req.error(400, 'Das Buch wurde bereits zurückgegeben.')

  await UPDATE(req.subject).with({ returnDate: new Date().toISOString().substring(0, 10) })
  req.info('Das Buch wurde zurückgegeben.')
}
