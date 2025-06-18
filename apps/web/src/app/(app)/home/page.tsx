import { createClient } from "@/lib/supabase/server";
import { formatCents } from "@/lib/money";

export default async function HomePage() {
  const supabase = createClient();
  const { data: rows } = await supabase.from("services").select("*").order("minutes");

  return (
    <div className="text-center">
      <h1 className="font-serif text-5xl">Menu</h1>
      <ul className="mt-10 space-y-5 font-serif text-2xl">
        {(rows || []).map((r) => (
          <li key={r.id} className="flex justify-between">
            <span>{r.name}</span>
            <span className="text-row-ink/50">{r.minutes}m · {formatCents(r.price_cents)}</span>
          </li>
        ))}
      </ul>
    </div>
  );
}
