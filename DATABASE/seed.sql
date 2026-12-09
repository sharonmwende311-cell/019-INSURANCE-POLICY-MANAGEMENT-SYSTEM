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