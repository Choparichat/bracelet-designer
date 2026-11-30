// Supabase settings for the shop's own website.
// Copy them from Supabase: Project Settings → API (Project URL, and the "anon public" key).
// The anon key is safe to put here: only the shop owner's email can save, which the database rules enforce.
window.SHOP_CONFIG = {
  supabaseUrl: "",   // e.g. "https://abcdefgh.supabase.co"
  anonKey: "",       // the long "anon public" key
  bucket: "shop"
};
