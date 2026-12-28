CREATE TABLE public.businesses (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
  name text NOT NULL,
  category text NOT NULL CHECK (category IN ('mess', 'khanaval', 'tiffin', 'dabba', 'meal_subscription', 'other')),
  timezone text NOT NULL DEFAULT 'Asia/Kolkata',
  onboarding_status text NOT NULL DEFAULT 'draft' CHECK (onboarding_status IN ('draft', 'active', 'suspended')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX businesses_owner_user_id_idx ON public.businesses(owner_user_id);

CREATE TABLE public.user_roles (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  role text NOT NULL CHECK (role IN ('super_admin', 'business_admin', 'customer')),
  business_id uuid REFERENCES public.businesses(id) ON DELETE CASCADE,
  granted_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT user_roles_scope_check CHECK (
    (role = 'business_admin' AND business_id IS NOT NULL)
    OR (role IN ('super_admin', 'customer') AND business_id IS NULL)
  )
);
CREATE UNIQUE INDEX user_roles_business_unique ON public.user_roles(user_id, role, business_id) WHERE business_id IS NOT NULL;
CREATE UNIQUE INDEX user_roles_global_unique ON public.user_roles(user_id, role) WHERE business_id IS NULL;
CREATE INDEX user_roles_business_id_idx ON public.user_roles(business_id);

CREATE TABLE public.profiles (
  user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name text NOT NULL DEFAULT '',
  avatar_path text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.business_memberships (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  business_id uuid NOT NULL REFERENCES public.businesses(id) ON DELETE CASCADE,
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  display_name text NOT NULL DEFAULT '',
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('invited', 'active', 'suspended', 'removed')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT business_memberships_business_user_unique UNIQUE (business_id, user_id)
);
CREATE INDEX business_memberships_user_id_idx ON public.business_memberships(user_id, created_at DESC);
CREATE INDEX business_memberships_business_id_idx ON public.business_memberships(business_id, created_at DESC);

CREATE FUNCTION public.has_business_role(p_business_id uuid, p_role text)
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.user_roles AS ur
    WHERE ur.user_id = (select auth.uid())
      AND ur.business_id = p_business_id
      AND ur.role = p_role
  );
$$;
REVOKE ALL ON FUNCTION public.has_business_role(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.has_business_role(uuid, text) TO authenticated;

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_roles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.businesses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.business_memberships ENABLE ROW LEVEL SECURITY;

GRANT SELECT ON public.profiles, public.user_roles, public.businesses, public.business_memberships TO authenticated;
GRANT UPDATE (name, category, timezone) ON public.businesses TO authenticated;

CREATE POLICY profiles_select_own ON public.profiles
  FOR SELECT TO authenticated
  USING (user_id = (select auth.uid()));
CREATE POLICY user_roles_select_own ON public.user_roles
  FOR SELECT TO authenticated
  USING (user_id = (select auth.uid()));
CREATE POLICY businesses_select_members ON public.businesses
  FOR SELECT TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.business_memberships AS bm
      WHERE bm.business_id = businesses.id
        AND bm.user_id = (select auth.uid())
        AND bm.status = 'active'
    )
  );
CREATE POLICY businesses_update_admin ON public.businesses
  FOR UPDATE TO authenticated
  USING ((select public.has_business_role(id, 'business_admin')))
  WITH CHECK ((select public.has_business_role(id, 'business_admin')));
CREATE POLICY business_memberships_select_self_or_admin ON public.business_memberships
  FOR SELECT TO authenticated
  USING (
    user_id = (select auth.uid())
    OR (select public.has_business_role(business_id, 'business_admin'))
  );

CREATE FUNCTION public.handle_new_meal_service_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
  INSERT INTO public.profiles (user_id, full_name)
  VALUES (
    NEW.id,
    COALESCE(NULLIF(btrim(NEW.raw_user_meta_data ->> 'full_name'), ''), '')
  )
  ON CONFLICT (user_id) DO NOTHING;

  INSERT INTO public.user_roles (user_id, role, business_id)
  VALUES (NEW.id, 'customer', NULL)
  ON CONFLICT (user_id, role) WHERE business_id IS NULL DO NOTHING;

  RETURN NEW;
END;
$$;
CREATE TRIGGER on_auth_user_created_meal_service
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_meal_service_user();

CREATE FUNCTION public.create_business_for_current_user(
  p_name text,
  p_category text,
  p_timezone text DEFAULT 'Asia/Kolkata'
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  current_user_id uuid := auth.uid();
  new_business_id uuid;
  normalized_name text := btrim(p_name);
  profile_name text;
BEGIN
  IF current_user_id IS NULL THEN
    RAISE EXCEPTION 'Sign-in is required.' USING ERRCODE = '28000';
  END IF;
  IF normalized_name IS NULL OR length(normalized_name) < 2 OR length(normalized_name) > 120 THEN
    RAISE EXCEPTION 'Enter a business name between 2 and 120 characters.' USING ERRCODE = '22023';
  END IF;
  IF p_category NOT IN ('mess', 'khanaval', 'tiffin', 'dabba', 'meal_subscription', 'other') THEN
    RAISE EXCEPTION 'Choose a supported business type.' USING ERRCODE = '22023';
  END IF;
  IF p_timezone IS NULL OR NOT EXISTS (
    SELECT 1 FROM pg_catalog.pg_timezone_names WHERE name = p_timezone
  ) THEN
    RAISE EXCEPTION 'Choose a valid time zone.' USING ERRCODE = '22023';
  END IF;

  SELECT p.full_name INTO profile_name FROM public.profiles AS p WHERE p.user_id = current_user_id;
  INSERT INTO public.businesses (owner_user_id, name, category, timezone)
  VALUES (current_user_id, normalized_name, p_category, p_timezone)
  RETURNING id INTO new_business_id;

  INSERT INTO public.business_memberships (business_id, user_id, display_name, status)
  VALUES (new_business_id, current_user_id, COALESCE(profile_name, ''), 'active');
  INSERT INTO public.user_roles (user_id, role, business_id)
  VALUES (current_user_id, 'business_admin', new_business_id);

  RETURN new_business_id;
END;
$$;
REVOKE ALL ON FUNCTION public.create_business_for_current_user(text, text, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.create_business_for_current_user(text, text, text) TO authenticated;

CREATE FUNCTION public.update_my_profile(
  p_full_name text,
  p_avatar_path text DEFAULT NULL,
  p_clear_avatar boolean DEFAULT false
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  current_user_id uuid := auth.uid();
  normalized_name text := btrim(p_full_name);
BEGIN
  IF current_user_id IS NULL THEN
    RAISE EXCEPTION 'Sign-in is required.' USING ERRCODE = '28000';
  END IF;
  IF normalized_name IS NULL OR length(normalized_name) < 1 OR length(normalized_name) > 80 THEN
    RAISE EXCEPTION 'Enter a name between 1 and 80 characters.' USING ERRCODE = '22023';
  END IF;
  IF p_avatar_path IS NOT NULL AND p_avatar_path <> (current_user_id::text || '/avatar.jpg') THEN
    RAISE EXCEPTION 'That profile photo is not available.' USING ERRCODE = '22023';
  END IF;

  UPDATE public.profiles
  SET full_name = normalized_name,
      avatar_path = CASE WHEN p_clear_avatar THEN NULL ELSE COALESCE(p_avatar_path, avatar_path) END,
      updated_at = now()
  WHERE user_id = current_user_id;

  UPDATE public.business_memberships
  SET display_name = normalized_name, updated_at = now()
  WHERE user_id = current_user_id;
END;
$$;
REVOKE ALL ON FUNCTION public.update_my_profile(text, text, boolean) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.update_my_profile(text, text, boolean) TO authenticated;

CREATE FUNCTION public.delete_my_account()
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  current_user_id uuid := auth.uid();
BEGIN
  IF current_user_id IS NULL THEN
    RAISE EXCEPTION 'Sign-in is required.' USING ERRCODE = '28000';
  END IF;
  IF EXISTS (
    SELECT 1 FROM public.businesses AS b
    WHERE b.owner_user_id = current_user_id AND b.onboarding_status <> 'draft'
  ) THEN
    RAISE EXCEPTION 'Remove or transfer active businesses before deleting this account.' USING ERRCODE = 'P0001';
  END IF;

  DELETE FROM public.businesses WHERE owner_user_id = current_user_id;
  DELETE FROM auth.users WHERE id = current_user_id;
END;
$$;
REVOKE ALL ON FUNCTION public.delete_my_account() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.delete_my_account() TO authenticated;

CREATE POLICY profile_photos_select_own ON storage.objects
  FOR SELECT TO authenticated
  USING (bucket_id = 'profile-photos' AND (storage.foldername(name))[1] = (select auth.uid())::text);
CREATE POLICY profile_photos_insert_own ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'profile-photos' AND (storage.foldername(name))[1] = (select auth.uid())::text);
CREATE POLICY profile_photos_update_own ON storage.objects
  FOR UPDATE TO authenticated
  USING (bucket_id = 'profile-photos' AND (storage.foldername(name))[1] = (select auth.uid())::text)
  WITH CHECK (bucket_id = 'profile-photos' AND (storage.foldername(name))[1] = (select auth.uid())::text);
CREATE POLICY profile_photos_delete_own ON storage.objects
  FOR DELETE TO authenticated
  USING (bucket_id = 'profile-photos' AND (storage.foldername(name))[1] = (select auth.uid())::text);