import { bookChair } from "../actions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { createClient } from "@/lib/supabase/server";

export default async function ChairPage() {
  const supabase = createClient();
  const { data: stylists } = await supabase.from("stylists").select("*").order("full_name");
  const { data: services } = await supabase.from("services").select("*").order("name");

  return (
    <div>
      <h1 className="text-center font-serif text-5xl">Chair</h1>
      <form action={bookChair} className="mt-8 space-y-4">
        <label className="block text-sm">
          Who
          <select name="stylist" className="mt-1 h-10 w-full rounded-full border border-row-ink/15 bg-white px-4 text-sm" required>
            {(stylists || []).map((d) => (
              <option key={d.id} value={d.id}>{d.full_name} · {d.craft}</option>
            ))}
          </select>
        </label>
        <label className="block text-sm">
          What
          <select name="service" className="mt-1 h-10 w-full rounded-full border border-row-ink/15 bg-white px-4 text-sm" required>
            {(services || []).map((d) => (
              <option key={d.id} value={d.id}>{d.name}</option>
            ))}
          </select>
        </label>
        <label className="block text-sm">When<Input name="when" type="datetime-local" required className="mt-1" /></label>
        <Button type="submit" className="w-full">Hold the chair</Button>
      </form>
    </div>
  );
}
