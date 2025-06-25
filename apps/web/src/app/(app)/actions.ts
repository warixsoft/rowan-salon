"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

export async function bookChair(formData: FormData) {
  const supabase = createClient();
  const stylist = String(formData.get("stylist") || "");
  const service = String(formData.get("service") || "");
  const when = String(formData.get("when") || "");
  if (!stylist || !service || !when) return;
  await supabase.rpc("book_chair", {
    stylist,
    service,
    starts: new Date(when).toISOString(),
  });
  revalidatePath("/home");
  revalidatePath("/chair");
}

export async function signOut() {
  const supabase = createClient();
  await supabase.auth.signOut();
}
