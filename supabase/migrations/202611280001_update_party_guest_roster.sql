-- Update the invite list for the party. Removing the former guest also removes
-- their linked RSVP row through the graduation_attendance foreign key cascade.
delete from public.graduation_guests
where normalized_name = 'nassanga cindy akello';

insert into public.graduation_guests (full_name, normalized_name) values
  ('Lelo Ian', 'lelo ian'),
  ('Aber Samantha', 'aber samantha'),
  ('Kwiyocwiny Noeline', 'kwiyocwiny noeline'),
  ('Kissa Paxton David', 'kissa paxton david'),
  ('Kissa Phillantha', 'kissa phillantha'),
  ('Kissa Austin', 'kissa austin'),
  ('Kissa Pelton', 'kissa pelton'),
  ('Sarah', 'sarah'),
  ('Blessing', 'blessing'),
  ('Gracious', 'gracious'),
  ('Cresent Elsie', 'cresent elsie'),
  ('Noel Chombe', 'noel chombe'),
  ('Nyamutoro Perry', 'nyamutoro perry'),
  ('Judith', 'judith'),
  ('Topista', 'topista'),
  ('Favour', 'favour'),
  ('Maria Martha', 'maria martha'),
  ('Mukisa Samuel', 'mukisa samuel'),
  ('Bwogi Kevin', 'bwogi kevin'),
  ('Kemirembe Martha', 'kemirembe martha'),
  ('Collins', 'collins'),
  ('Liberty', 'liberty'),
  ('Okello Emmanuel', 'okello emmanuel'),
  ('Amongin Eden', 'amongin eden'),
  ('Shaban Hamza', 'shaban hamza'),
  ('Silver', 'silver'),
  ('Kevin', 'kevin'),
  ('Gladys', 'gladys'),
  ('Dorris', 'dorris'),
  ('Vasty', 'vasty'),
  ('Biroma', 'biroma')
on conflict (normalized_name) do update set full_name = excluded.full_name;

insert into public.graduation_attendance (guest_id, status)
select id, 'pending'
from public.graduation_guests
where normalized_name in (
  'lelo ian', 'kwiyocwiny noeline', 'kissa paxton david', 'kissa phillantha',
  'kissa austin', 'kissa pelton', 'sarah', 'blessing', 'gracious',
  'cresent elsie', 'noel chombe', 'nyamutoro perry', 'judith', 'topista',
  'favour', 'maria martha', 'mukisa samuel', 'bwogi kevin', 'kemirembe martha',
  'okello emmanuel', 'amongin eden', 'shaban hamza', 'silver', 'kevin',
  'gladys', 'dorris', 'biroma', 'vasty', 'aber samantha', 'Collins', 'Liberty'
)
on conflict (guest_id) do nothing;
