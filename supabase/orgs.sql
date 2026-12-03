alter policy "Enable read access for all users"
on "public"."organização"
to public
using (
  true
);
