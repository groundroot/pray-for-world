// Supabase DB 타입 — DATABASE_SCHEMA.md의 스키마 기준
// (supabase gen types로 자동생성 전까지 수동 유지)

export type ProfileRole = "user" | "editor" | "admin";

export interface Profile {
  id: string;
  username: string | null;
  display_name: string | null;
  avatar_url: string | null;
  locale: "ko" | "en";
  timezone: string | null;
  role: ProfileRole;
  created_at: string;
  updated_at: string;
}

export type CountryStatus = "draft" | "published" | "archived";

export interface Country {
  id: string;
  code: string;
  code3: string | null;
  numeric_code: number | null;
  emoji_flag: string | null;
  capital: string | null;
  population: bigint | null;
  region: string | null;
  subregion: string | null;
  latitude: number | null;
  longitude: number | null;
  area_km2: number | null;
  timezone: string | null;
  currency_code: string | null;
  calling_code: string | null;
  drive_side: "left" | "right" | null;
  internet_tld: string | null;
  is_priority: boolean;
  status: CountryStatus;
  created_at: string;
  updated_at: string;
}

export interface CountryTranslation {
  id: string;
  country_id: string;
  locale: "ko" | "en";
  name: string;
  slug: string;
  description: string | null;
}

export interface CountryWithTranslation extends Country {
  translation_name: string | null;
  translation_description: string | null;
}

export type PrayerTopicCategory =
  | "church"
  | "mission"
  | "persecution"
  | "disaster"
  | "children"
  | "refugees"
  | "peace"
  | "other";

export interface PrayerTopic {
  id: string;
  country_id: string;
  category: PrayerTopicCategory;
  sort_order: number;
  status: CountryStatus;
  is_urgent: boolean;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface PrayerTopicTranslation {
  id: string;
  topic_id: string;
  locale: "ko" | "en";
  title: string;
  body: string | null;
}

export interface PrayerTopicWithTranslation extends PrayerTopic {
  title: string;
  body: string | null;
}

export type PrayerMode = "silent" | "read";

export function isPrayerMode(value: unknown): value is PrayerMode {
  return value === "silent" || value === "read";
}

export interface PrayerSession {
  id: string;
  user_id: string;
  country_id: string;
  mode: PrayerMode;
  started_at: string;
  ended_at: string;
  duration_seconds: number;
  client_id: string;
  created_at: string;
}

export interface PersecutionStatus {
  id: string;
  country_id: string;
  wwl_rank: number | null;
  wwl_level: string | null;
  government_restrictions: string | null;
  social_hostilities: string | null;
  source_id: string | null;
  reference_year: number | null;
  published_at: string | null;
  verified_at: string | null;
}

export interface MissionStatus {
  id: string;
  country_id: string;
  unreached_people_groups: number | null;
  evangelized_percent: number | null;
  bible_translation_status: string | null;
  missionary_access: string | null;
  local_church_situation: string | null;
  source_id: string | null;
  reference_year: number | null;
  published_at: string | null;
  verified_at: string | null;
}

export interface CountryDetails {
  id: string;
  country_id: string;
  government_type: string | null;
  head_of_state: string | null;
  independence: string | null;
  gdp_nominal_usd: number | null;
  gdp_per_capita_usd: number | null;
  currency_name: string | null;
  official_language: string | null;
  literacy_rate: number | null;
  life_expectancy: number | null;
  hdi_rank: number | null;
  human_rights_note: string | null;
  source_id: string | null;
  reference_year: number | null;
  published_at: string | null;
  verified_at: string | null;
}

export interface CountryDetailTranslation {
  id: string;
  detail_id: string;
  locale: "ko" | "en";
  political_note: string | null;
  cultural_note: string | null;
  social_note: string | null;
  economic_note: string | null;
}

export interface CountryGeo {
  id: string;
  country_id: string;
  geojson: Record<string, unknown>;
  source_id: string | null;
  reference_year: number | null;
  published_at: string | null;
}

export interface DashboardStats {
  prayerDays: number;
  countries: number;
  totalSeconds: number;
  sessions: number;
}
