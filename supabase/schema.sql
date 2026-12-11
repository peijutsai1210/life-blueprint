-- Life Blueprint Cross-Device Real-Time Sync Schema (Supabase PostgreSQL)
CREATE TABLE IF NOT EXISTS public.life_blueprint_states (
  user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  schema_version integer NOT NULL DEFAULT 2,
  revision bigint NOT NULL DEFAULT 1,
  device_id text NOT NULL DEFAULT '',
  state jsonb NOT NULL DEFAULT '{}'::jsonb,
  updated_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.life_blueprint_states ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "life_blueprint_select_own" ON public.life_blueprint_states;
CREATE POLICY "life_blueprint_select_own"
  ON public.life_blueprint_states FOR SELECT
  USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "life_blueprint_insert_own" ON public.life_blueprint_states;
CREATE POLICY "life_blueprint_insert_own"
  ON public.life_blueprint_states FOR INSERT
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "life_blueprint_update_own" ON public.life_blueprint_states;
CREATE POLICY "life_blueprint_update_own"
  ON public.life_blueprint_states FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "life_blueprint_delete_own" ON public.life_blueprint_states;
CREATE POLICY "life_blueprint_delete_own"
  ON public.life_blueprint_states FOR DELETE
  USING (auth.uid() = user_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON public.life_blueprint_states TO authenticated;
REVOKE ALL ON public.life_blueprint_states FROM anon;

ALTER TABLE public.life_blueprint_states REPLICA IDENTITY FULL;
ALTER PUBLICATION supabase_realtime ADD TABLE public.life_blueprint_states;
