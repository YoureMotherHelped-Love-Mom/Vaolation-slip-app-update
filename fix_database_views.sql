-- Fix for broken student_stats view
-- This recreates the view without dependency on the deleted student_offense_counts table

-- Drop the existing broken view
DROP VIEW IF EXISTS student_stats;

-- Create new student_stats view that works with current schema
CREATE VIEW student_stats AS
SELECT 
    s.student_id,
    s.student_name,
    s.year_level,
    s.course,
    s.section,
    COALESCE(
        (SELECT MAX(offense_count) 
         FROM student_violation_offense_counts svoc 
         WHERE svoc.student_id = s.student_id), 
        0
    ) AS current_offense_count,
    COUNT(v.id) AS total_violations
FROM students s
LEFT JOIN violations v ON s.student_id = v.student_id
GROUP BY s.student_id, s.student_name, s.year_level, s.course, s.section;

-- Clean up duplicate violation types with slight differences
-- Note: This will merge similar violation types - review before running

-- First, let's see what duplicates exist (commented for safety)
/*
SELECT violation_name, COUNT(*) as count
FROM violation_types 
GROUP BY violation_name 
HAVING COUNT(*) > 1;

-- Examples of similar violations that could be merged:
-- 'Cheating/Academic Dishonesty' vs 'Cheating / Academic Dishonesty'
-- 'Theft/Stealing' vs 'Theft / Stealing'
-- 'Inflicting/Direct Assault' vs 'Inflicting / Direct Assault'
-- 'Possession/Use of Prohibited Drugs' vs 'Use/Possession of Prohibited Drugs'
-- 'Possession/Use of Liquor/Alcoholic Beverages' vs 'Use/Possession of Liquor/Alcohol'
-- 'Organizing, planning or joining to any group or fraternity activity' vs 'Organizing, planning or joining to any group or fraternity activity.'
-- 'Wearing of earring' vs 'Wearing of earrings' (singular vs plural)
*/

-- Update violation_details to use standardized violation names
UPDATE violation_details SET violation_type = 'Cheating/Academic Dishonesty' 
WHERE violation_type = 'Cheating / Academic Dishonesty';

UPDATE violation_details SET violation_type = 'Theft/Stealing' 
WHERE violation_type = 'Theft / Stealing';

UPDATE violation_details SET violation_type = 'Inflicting/Direct Assault' 
WHERE violation_type = 'Inflicting / Direct Assault';

UPDATE violation_details SET violation_type = 'Use/Possession of Prohibited Drugs' 
WHERE violation_type = 'Possession/Use of Prohibited Drugs';

UPDATE violation_details SET violation_type = 'Use/Possession of Liquor/Alcohol' 
WHERE violation_type = 'Possession/Use of Liquor/Alcoholic Beverages';

UPDATE violation_details SET violation_type = 'Organizing/joining fraternity activities' 
WHERE violation_type IN (
    'Organizing, planning or joining to any group or fraternity activity',
    'Organizing, planning or joining to any group or fraternity activity.'
);

UPDATE violation_details SET violation_type = 'Using cellphones/ gadgets during class hours' 
WHERE violation_type = 'Using cellphones/ gadgets during class hours.';

UPDATE violation_details SET violation_type = 'Wearing of earrings' 
WHERE violation_type = 'Wearing of earring';

-- Update student_violation_offense_counts to use standardized names
UPDATE student_violation_offense_counts SET violation_type = 'Cheating/Academic Dishonesty' 
WHERE violation_type = 'Cheating / Academic Dishonesty';

UPDATE student_violation_offense_counts SET violation_type = 'Theft/Stealing' 
WHERE violation_type = 'Theft / Stealing';

UPDATE student_violation_offense_counts SET violation_type = 'Inflicting/Direct Assault' 
WHERE violation_type = 'Inflicting / Direct Assault';

UPDATE student_violation_offense_counts SET violation_type = 'Use/Possession of Prohibited Drugs' 
WHERE violation_type = 'Possession/Use of Prohibited Drugs';

UPDATE student_violation_offense_counts SET violation_type = 'Use/Possession of Liquor/Alcohol' 
WHERE violation_type = 'Possession/Use of Liquor/Alcoholic Beverages';

UPDATE student_violation_offense_counts SET violation_type = 'Organizing/joining fraternity activities' 
WHERE violation_type IN (
    'Organizing, planning or joining to any group or fraternity activity',
    'Organizing, planning or joining to any group or fraternity activity.'
);

UPDATE student_violation_offense_counts SET violation_type = 'Using cellphones/ gadgets during class hours' 
WHERE violation_type = 'Using cellphones/ gadgets during class hours.';

UPDATE student_violation_offense_counts SET violation_type = 'Wearing of earrings' 
WHERE violation_type = 'Wearing of earring';

-- Deactivate duplicate violation types (don't delete to preserve foreign key integrity)
UPDATE violation_types SET is_active = 0 
WHERE violation_name IN (
    'Cheating / Academic Dishonesty',
    'Theft / Stealing', 
    'Inflicting / Direct Assault',
    'Possession/Use of Prohibited Drugs',
    'Possession/Use of Liquor/Alcoholic Beverages',
    'Organizing, planning or joining to any group or fraternity activity',
    'Organizing, planning or joining to any group or fraternity activity.',
    'Using cellphones/ gadgets during class hours.',
    'Wearing of earring'
);

-- Verify the view works
SELECT * FROM student_stats LIMIT 5;