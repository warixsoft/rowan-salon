"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

export function Sidebar({ staff }: { staff: boolean }) {
  const pathname = usePathname();
  const items = [
    { href: "/home", label: "Menu" },
    { href: "/chair", label: "Chair" },
    { href: "/settings", label: "You" },
  ];
  return (
    <aside className="hidden py-10 text-center md:block">
      <Link href="/home" className="font-serif text-3xl">Rowan</Link>
      <nav className="mt-8 flex justify-center gap-6 text-xs tracking-[0.25em] uppercase">
        {items.map((item) => (
          <Link key={item.href} href={item.href} className={cn(pathname === item.href ? "text-row-rose" : "text-row-ink/40")}>
            {item.label}
          </Link>
        ))}
        {staff ? (
          <Link href="/floor" className={cn(pathname === "/floor" ? "text-row-rose" : "text-row-ink/40")}>Floor</Link>
        ) : null}
      </nav>
    </aside>
  );
}
