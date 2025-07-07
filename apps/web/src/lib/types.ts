export type Profile = { id: string; full_name: string; email: string | null; role: "guest" | "staff" };
export type Stylist = { id: string; full_name: string; craft: string };
export type Service = { id: string; name: string; minutes: number; price_cents: number };
