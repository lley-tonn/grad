-- Update the party guest list. Removed guests' RSVP rows are deleted through
-- the graduation_attendance foreign key cascade.
delete from public.graduation_guests
where normalized_name in (
  'walter pimego',
  'piracel peace pimego',
  'pimego edward'
);

insert into public.graduation_guests (full_name, normalized_name) values
  ('Cyndi', 'cyndi'),
  ('Gloria', 'gloria')
on conflict (normalized_name) do update set full_name = excluded.full_name;

insert into public.graduation_attendance (guest_id, status)
select id, 'pending'
from public.graduation_guests
where normalized_name in ('cyndi', 'gloria')
on conflict (guest_id) do nothing;
