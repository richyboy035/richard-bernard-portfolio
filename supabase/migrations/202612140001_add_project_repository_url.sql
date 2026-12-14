-- Store a repository/source-code link separately from live demos and prototypes.
alter table public.projects
  add column if not exists repository_url text;
