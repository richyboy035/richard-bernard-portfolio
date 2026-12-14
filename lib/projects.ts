import { createClient } from '@supabase/supabase-js';
import type { Project } from '@/data/projects';
import type { Database, ProjectRow } from '@/lib/supabase/database.types';

function toProject(row: ProjectRow): Project {
  return {
    slug: row.slug,
    name: row.name,
    type: row.type,
    desc: row.description,
    tags: row.tags ?? [],
    visual: row.visual,
    featured: row.featured,
    liveUrl: row.live_url ?? undefined,
    repositoryUrl: row.repository_url ?? undefined,
    prototypeUrl: row.prototype_url ?? undefined,
    behanceUrl: row.behance_url ?? undefined,
    category: row.category,
    role: row.role,
    year: row.year,
    overview: row.overview,
    challenge: row.challenge,
    approach: row.approach,
    solution: row.solution,
    highlights: row.highlights ?? [],
    keyDecision: row.key_decision,
    outcome: row.outcome,
    technologies: row.technologies ?? [],
    coverImage: row.cover_image ?? undefined,
    galleryImages: row.slug === 'richard-luxury-hotel'
      ? ['/images/case-studies/richard-hotel-home.jpg', '/images/case-studies/richard-hotel-rooms.jpg', '/images/case-studies/richard-hotel-spaces.jpg', '/images/case-studies/richard-hotel-experiences.jpg', '/images/case-studies/richard-hotel-booking.jpg', '/images/case-studies/richard-hotel-gallery.jpg']
      : row.slug === 'novawallet'
        ? ['/images/case-studies/novawallet-splash.jpg', '/images/case-studies/novawallet-signin.jpg', '/images/case-studies/novawallet-signup.jpg']
        : undefined,
  };
}

/**
 * Returns null when Supabase is not configured or temporarily unavailable.
 * Callers can then keep rendering the existing local project data.
 */
export async function getPublishedProjects(): Promise<Project[] | null> {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const publishableKey = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY;

  if (!url || !publishableKey) return null;

  try {
    const supabase = createClient<Database>(url, publishableKey, {
      auth: {
        autoRefreshToken: false,
        persistSession: false,
        detectSessionInUrl: false,
      },
    });

    const { data, error } = await supabase
      .from('projects')
      .select('*')
      .eq('status', 'published')
      .order('sort_order', { ascending: true })
      .order('created_at', { ascending: true });

    if (error) {
      console.error('Unable to load published projects from Supabase:', error.message);
      return null;
    }

    return (data ?? []).map(toProject);
  } catch (error) {
    console.error('Supabase project query failed:', error);
    return null;
  }
}
