alter policy "Enable users to view their own data only"
on "public"."usuarios"
to authenticated
using (
  (( SELECT auth.uid() AS uid) = id)
);


