-- Rozana Fashion Buying Workflow — Supabase schema
-- Run this once in your Supabase project: SQL Editor → New query → paste → Run.

-- Tables ---------------------------------------------------------------
create table if not exists public.submissions (
  submission_id              text primary key,
  buyer                      text,
  market                     text,
  visit_date                 text,
  category                   text,
  created_at                 timestamptz not null default now(),
  current_stage              text not null default 'design-lead',
  design_lead_name           text,
  design_lead_completed_at   timestamptz,
  category_head_name         text,
  category_head_completed_at timestamptz,
  final_name                 text,
  final_completed_at         timestamptz
);

create table if not exists public.items (
  item_id              text primary key,
  submission_id        text not null references public.submissions(submission_id) on delete cascade,
  order_num            int  not null,
  description          text,
  photo_url            text,
  cp                   numeric,
  mrp                  numeric,
  imu_pct              numeric,
  moq                  numeric,
  sell_through_pct     numeric,
  vendor               text,
  comment              text,
  design_lead_verdict  text,
  design_lead_note     text,
  design_lead_at       timestamptz,
  category_head_verdict text,
  category_head_note   text,
  category_head_at     timestamptz,
  final_verdict        text,
  final_note           text,
  final_at             timestamptz
);

create index if not exists items_submission_order_idx
  on public.items (submission_id, order_num);

-- Photo storage bucket -------------------------------------------------
-- Public bucket so reviewers can render <img src="..."> without auth.
insert into storage.buckets (id, name, public)
values ('buying-photos', 'buying-photos', true)
on conflict (id) do update set public = true;

-- RLS: the API uses the service-role key (full access by default).
-- We keep RLS off for these tables so future client-side reads work too
-- if you ever wire them up. For now everything goes through the API.
alter table public.submissions disable row level security;
alter table public.items       disable row level security;
