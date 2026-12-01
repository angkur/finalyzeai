DROP POLICY IF EXISTS "Anyone can view few_shot_examples" ON public.few_shot_examples;
CREATE POLICY "Admins can view few_shot_examples" ON public.few_shot_examples FOR SELECT TO authenticated USING (public.has_role(auth.uid(), 'admin'::app_role));
DROP POLICY IF EXISTS "Anyone can view prompt_templates" ON public.prompt_templates;
CREATE POLICY "Admins can view prompt_templates" ON public.prompt_templates FOR SELECT TO authenticated USING (public.has_role(auth.uid(), 'admin'::app_role));
DROP POLICY IF EXISTS "Anyone can submit contact messages" ON public.contact_messages;
CREATE POLICY "Anyone can submit valid contact messages" ON public.contact_messages FOR INSERT TO anon, authenticated WITH CHECK (
  length(name) BETWEEN 1 AND 100
  AND length(email) BETWEEN 5 AND 255
  AND email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'
  AND length(message) BETWEEN 10 AND 5000
  AND is_read = false
);