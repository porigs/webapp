alter policy "auth sees level"
on "public"."mural"
to anon, authenticated, authenticator
using (
  (auth <= ( SELECT usuarios.lvl
   FROM usuarios
  WHERE (usuarios.id = ( SELECT auth.uid() AS uid))))
);
