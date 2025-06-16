import { redirect } from "next/navigation";
import { Header } from "@/components/header";
import { MobileNav } from "@/components/mobile-nav";
import { Sidebar } from "@/components/sidebar";
import { createClient } from "@/lib/supabase/server";

type Profile = { id: string; full_name: string; email: string | null; role: "guest" | "staff" };

export default async function AppLayout({ children }: { children: React.ReactNode }) {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) redirect("/login");
  const { data: profile } = await supabase.from("profiles").select("id, full_name, email, role").eq("id", user.id).single();
  if (!profile) redirect("/login");
  const typed = profile as Profile;
  return (
    <div className="flex min-h-screen flex-col bg-row-cream">
      <Sidebar staff={typed.role === "staff"} />
      <Header name={typed.full_name} />
      <div className="mx-auto w-full max-w-md flex-1 px-6 py-8 pb-20">{children}</div>
      <MobileNav />
    </div>
  );
}
