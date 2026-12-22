-- Verified batch 1 (Dec 21, 2026). Run in Supabase SQL Editor. Safe to re-run.
begin;

update scholarships set application_url='https://scholarshipamerica.org/scholarship/equitableexcellence/', amount_min=5000, amount_max=5000, deadline='2026-12-22', last_verified_on='2026-12-21' where name = 'Equitable Excellence Scholarship Program';

update scholarships set application_url='https://burgerking.scholarsapply.org', amount_min=1000, amount_max=60000, deadline='2026-12-15', last_verified_on='2026-12-21' where name = 'Burger King Scholars Program';

update scholarships set application_url='https://enf.elks.org/MVS', amount_min=1000, amount_max=7500, deadline='2026-11-12', last_verified_on='2026-12-21' where name = 'Elks National Foundation Most Valuable Student Scholarship Contest';

update scholarships set application_url='https://www.jkcf.org/our-scholarships/college-scholarship-program/how-to-apply/', amount_min=55000, amount_max=55000, deadline='2026-11-12', last_verified_on='2026-12-21' where name = 'Jack Kent Cooke Foundation College Scholarship Program';

update scholarships set application_url='https://ronbrown.org/apply/faq/', amount_min=10000, amount_max=40000, deadline='2026-12-01', demographic_tags=array['black'], last_verified_on='2026-12-21' where name = 'Ron Brown Scholar Program';

update scholarships set application_url='https://jackierobinson.org/apply/', amount_min=7500, amount_max=30000, deadline='2027-01-07', demographic_tags=array['underrepresented_minority'], last_verified_on='2026-12-21' where name = 'Jackie Robinson Foundation Scholarship Program';

-- Amazon: sources disagree (Jan 15 vs Jan 22, 2027). Earlier date used so no one misses it.
update scholarships set application_url='https://scholarshipamerica.org/scholarship/amazonfutureengineer/', amount_max=40000, deadline='2027-01-15', last_verified_on='2026-12-21' where name in ('Amazon Future Engineer Scholarship Program','Amazon Future Engineer Scholarship');

update scholarships set application_url='https://goldwaterscholarship.gov/apply', amount_min=7500, amount_max=7500, deadline='2027-01-29', last_verified_on='2026-12-21',
  description = description || ' Note: students cannot apply directly; your college must nominate you, and campus deadlines are earlier.' where name = 'Barry M. Goldwater Scholarship' and description not like '%cannot apply directly%';

update scholarships set application_url='https://www.udall.gov/OurPrograms/Scholarship/Scholarship.aspx', amount_min=7000, amount_max=7000, deadline='2027-03-04', last_verified_on='2026-12-21',
  description = description || ' Note: your college must nominate you; campus deadlines are earlier.' where name = 'Udall Undergraduate Scholarship' and description not like '%must nominate%';

update scholarships set application_url='https://terryfoundation.org/apply/', scope='state', eligible_states=array['TX'], last_verified_on='2026-12-21',
  description = description || ' Note: Texas high school seniors attending a partner Texas public university. Apply through the university; deadlines vary by campus (many are Dec 15 to mid-January). Award covers cost of attendance.' where name = 'Terry Foundation Scholarship' and description not like '%partner Texas public%';

update scholarships set application_url='https://kohleducation.org/studentexcellence', amount_min=10000, amount_max=10000, scope='state', eligible_states=array['WI'], last_verified_on='2026-12-21' where name = 'Herb Kohl Educational Foundation Student Excellence Scholarship';

-- Reported discontinued since 2024.
delete from scholarships where name = 'Herb Kohl Educational Foundation Student Initiative Scholarship';

commit;

-- Check: should show 12 rows
select name, amount_min, amount_max, deadline, last_verified_on from scholarships where last_verified_on = '2026-12-21' order by name;
