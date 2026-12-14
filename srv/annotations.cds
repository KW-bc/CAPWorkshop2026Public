// Einstiegspunkt für alle Annotations.
// Dateien in Unterordnern von srv/ werden NICHT automatisch geladen -> hier eintragen!

// CustomerService
using from './annotations/CustomerService/auth';
using from './annotations/CustomerService/labels';
using from './annotations/CustomerService/validation';

// AdminService
using from './annotations/AdminService/auth';
using from './annotations/AdminService/labels';
using from './annotations/AdminService/validation';
using from './annotations/AdminService/changes';
