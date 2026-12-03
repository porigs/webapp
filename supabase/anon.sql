alter policy "anon sees all"
on "public"."mural"
to anon
using (
  (auth = 0)
);
