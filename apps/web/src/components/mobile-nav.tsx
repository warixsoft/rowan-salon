"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

const items = [
  { href: "/home", label: "Menu" },
  { href: "/chair", label: "Chair" },
  { href: "/settings", label: "You" },
];

export function MobileNav() {
  const pathname = usePathname();
  return (
    <nav className="fixed bottom-0 left-0 right-0 z-20 flex bg-row-blush md:hidden">
      {items.map((item) => (
        <Link key={item.href} href={item.href} className={cn("flex-1 py-3 text-center text-xs tracking-widest uppercase", pathname === item.href ? "text-row-rose" : "text-row-ink/40")}>
          {item.label}
        </Link>
      ))}
    </nav>
  );
}
