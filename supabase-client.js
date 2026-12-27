const SUPABASE_URL = "https://yyibpjbkgamyrwflwoce.supabase.co";

const SUPABASE_KEY = "sb_publishable_OwA5wYPHzt8IMbUp_0wJcg_XOxjsI5C";

async function getTourismItems() {
  const response = await fetch(
    `${SUPABASE_URL}/rest/v1/tourism_items?select=*`,
    {
      headers: {
        apikey: SUPABASE_KEY,
        Authorization: `Bearer ${SUPABASE_KEY}`
      }
    }
  );

  if (!response.ok) {
    throw new Error("Gagal mengambil data Supabase");
  }

  return await response.json();
}
