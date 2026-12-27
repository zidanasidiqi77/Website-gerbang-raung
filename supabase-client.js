const SUPABASE_URL = "https://yyibpjbkgamyrwflwoce.supabase.co";

const SUPABASE_KEY = "sb_publishable_OwA5wYPHzt8IMbUp_0wJcg_XOxjsI5C";

async function getTourismItems() {
  const response = await fetch(
    `${SUPABASE_URL}/rest/v1/tour?select=*`,
    {
      headers: {
        apikey: SUPABASE_KEY,
        Authorization: `Bearer ${SUPABASE_KEY}`
      }
    }
  );

  if (!response.ok) {
    const detail = await response.text();
    throw new Error(`Gagal mengambil data Supabase (${response.status}): ${detail}`);
  }

  return await response.json();
}
