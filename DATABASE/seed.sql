
USE insurance_policy;


INSERT IGNORE INTO coverage_types
(coverage_name, description)
VALUES
('Third Party Only (TPO)',
 'Covers liability for injury or damage caused to third parties.'),
('Third Party, Fire & Theft (TPFT)',
 'Covers third-party liability, plus loss or damage caused by fire or theft.'),
('Comprehensive',
 'Covers third-party liability and damage to the insured vehicle, subject to policy terms.');


INSERT IGNORE INTO customers
(full_name, national_id, phone, email, address)
VALUES
('John Kamau', 'TEST-ID-001', '0700000001', 'john@example.test', 'Nyeri'),
('Mary Wanjiku', 'TEST-ID-002', '0700000002', 'mary@example.test', 'Nairobi'),
('Peter Mwangi', 'TEST-ID-003', '0700000003', 'peter@example.test', 'Embu');


INSERT IGNORE INTO vehicles
(customer_id, registration_number, make, model,
 manufacture_year, vehicle_type, chassis_number)
VALUES
(1, 'KDA 101A', 'Toyota', 'Corolla', 2019, 'Saloon', 'TEST-CHASSIS-001'),
(2, 'KDB 202B', 'Nissan', 'X-Trail', 2021, 'SUV', 'TEST-CHASSIS-002'),
(3, 'KDC 303C', 'Mazda', 'Demio', 2018, 'Hatchback', 'TEST-CHASSIS-003');


INSERT IGNORE INTO users
(full_name, email, password_hash, role, is_active)
VALUES
('Admin User', 'admin@example.test', 'DEMO_HASH_ADMIN', 'ADMIN', TRUE),
('Claims Officer', 'claims@example.test', 'DEMO_HASH_CLAIMS', 'CLAIMS_OFFICER', TRUE),
('Policy Officer', 'policy@example.test', 'DEMO_HASH_POLICY', 'POLICY_OFFICER', TRUE);

INSERT IGNORE INTO policies
(policy_number, customer_id, vehicle_id,
 coverage_type_id, start_date, end_date,
 premium_amount, status)
VALUES
('POL-2026-001', 1, 1, 1, '2026-12-01', '2027-11-30', 12000.00, 'ACTIVE'),
('POL-2026-002', 2, 2, 2, '2026-12-01', '2027-11-30', 25000.00, 'ACTIVE'),
('POL-2026-003', 3, 3, 3, '2026-12-01', '2027-11-30', 45000.00, 'ACTIVE');


INSERT IGNORE INTO premium_payments
(policy_id, amount_paid, payment_method,
 payment_reference, payment_status)
VALUES
(1, 12000.00, 'M-PESA', 'PAY-TEST-001', 'COMPLETED'),
(2, 15000.00, 'BANK TRANSFER', 'PAY-TEST-002', 'COMPLETED'),
(3, 45000.00, 'M-PESA', 'PAY-TEST-003', 'COMPLETED');


INSERT IGNORE INTO claims
(policy_id, claim_number, claim_type,
 incident_date, incident_location,
 description, claimed_amount, status)
VALUES
(1, 'CLM-2026-001', 'ACCIDENT', '2026-12-03', 'Nyeri',
 'Minor collision involving another vehicle.', 50000.00, 'SUBMITTED'),
(2, 'CLM-2026-002', 'THEFT', '2026-12-04', 'Nairobi',
 'Vehicle reported stolen.', 800000.00, 'SUBMITTED'),
(3, 'CLM-2026-003', 'ACCIDENT', '2026-12-05', 'Embu',
 'Vehicle sustained damage in a road accident.', 120000.00, 'SUBMITTED');


INSERT IGNORE INTO claim_approvals
(claim_id, reviewed_by, decision, remarks)
VALUES
(1, 2, 'PENDING', 'Awaiting review of the accident claim.'),
(2, 2, 'PENDING', 'Awaiting verification of the theft report.'),
(3, 2, 'PENDING', 'Awaiting review of the vehicle damage claim.');
