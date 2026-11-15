-- 学びの記録テーブル
create table public.learnings (
  id            bigint generated always as identity primary key,
  learned_on    date not null default current_date,  -- 日付
  theme         text not null,                       -- テーマ
  learned       text not null,                       -- 学んだこと
  insight       text,                                -- 気づき（詳細）
  created_at    timestamptz not null default now()
);

create index learnings_learned_on_idx on public.learnings (learned_on desc);

-- RLS（ログインユーザーのみ操作可）
alter table public.learnings enable row level security;

create policy "authenticated can manage learnings"
  on public.learnings
  for all
  to authenticated
  using (true)
  with check (true);
