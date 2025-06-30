import { redirect } from "next/navigation";
import { format, parseISO } from "date-fns";
import { createClient } from "@/lib/supabase/server";

export default async function FloorPage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: me } = await supabase.from("profiles").select("role").eq("id", user!.id).single();
  if (me?.role !== "staff") redirect("/home");
  const { data: rows } = await supabase.from("bookings").select("*").eq("status", "booked").order("starts_at");
  const { data: people } = await supabase.from("profiles").select("id, full_name");
  const names = new Map((people || []).map((p) => [p.id, p.full_name]));

  return (
    <div>
      <h1 className="text-center font-serif text-5xl">Floor</h1>
      <ul className="mt-8 space-y-3 text-sm">
        {(rows || []).map((r) => (
          <li key={r.id} className="flex justify-between border-b border-row-ink/10 py-3">
            <span>{format(parseISO(r.starts_at), "EEE d MMM HH:mm")}</span>
            <span className="text-row-ink/60">{names.get(r.user_id)}</span>
          </li>
        ))}
      </ul>
    </div>
  );
}
