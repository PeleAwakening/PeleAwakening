-- Chen Practice (Thursday & Saturday mornings): $15 online, $20 at class.
-- Yang Practice stays $10 / $15 with Free (Age 60+). Existing bookings keep
-- the price they were booked at (bookings store their own amounts).
update public.price_options po
   set amount_cents = v.amount_cents
  from (values
    ('online',    1500),
    ('in_person', 2000)
  ) as v (kind, amount_cents),
  public.class_types ct
 where ct.slug = 'tai-chi-chen'
   and po.class_type_id = ct.id
   and po.kind = v.kind;
