-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.submissions (
  submission_id uuid NOT NULL,
  participant_id text NOT NULL,
  submitted_at_utc timestamp with time zone NOT NULL DEFAULT now(),
  proficiency text NOT NULL DEFAULT 'Lesen'::text,
  CONSTRAINT submissions_pkey PRIMARY KEY (submission_id)
);
CREATE TABLE public.assignments (
  submission_id uuid NOT NULL,
  card_id text NOT NULL,
  level text NOT NULL CHECK (level = ANY (ARRAY['Pre-A1'::text, 'vor A1'::text, 'A1'::text, 'A2'::text, 'B1'::text, 'B2'::text, 'C1'::text, 'C2'::text])),
  confidence boolean,
  CONSTRAINT assignments_pkey PRIMARY KEY (submission_id, card_id),
  CONSTRAINT assignments_submission_id_fkey FOREIGN KEY (submission_id) REFERENCES public.submissions(submission_id)
);
CREATE TABLE public.cards (
  card_id text NOT NULL,
  card_text text NOT NULL,
  reference_level text NOT NULL CHECK (reference_level = ANY (ARRAY['Pre-A1'::text, 'vor A1'::text, 'A1'::text, 'A2'::text, 'B1'::text, 'B2'::text, 'C1'::text, 'C2'::text])),
  item_category text,
  category_number smallint,
  level_number smallint NOT NULL,
  sort_order smallint NOT NULL,
  proficiency text NOT NULL,
  CONSTRAINT cards_pkey PRIMARY KEY (card_id)
);
CREATE TABLE public.group_memberships (
  group_id text NOT NULL,
  participant_id text NOT NULL,
  proficiency text NOT NULL,
  CONSTRAINT group_memberships_pkey PRIMARY KEY (participant_id, proficiency)
);
