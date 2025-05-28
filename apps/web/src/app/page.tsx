import Link from "next/link";

export default function LandingPage() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center bg-row-cream px-6 py-16">
      <p className="text-[11px] tracking-[0.5em] uppercase text-row-rose">Clapton · Walk-ins till 4</p>
      <h1 className="mt-6 font-serif text-7xl">Rowan</h1>
      <ul className="mt-12 w-full max-w-xs space-y-4 text-center font-serif text-3xl">
        <li className="flex justify-between"><span>Cut</span><span>45m</span></li>
        <li className="flex justify-between"><span>Blow</span><span>70m</span></li>
        <li className="flex justify-between"><span>Colour</span><span>90m</span></li>
        <li className="flex justify-between"><span>Fringe</span><span>20m</span></li>
      </ul>
      <div className="mt-14 flex flex-col items-center gap-3 text-sm">
        <Link href="/signup" className="text-row-rose">
          Take a chair
        </Link>
        <Link href="/login" className="text-row-ink/40">
          I work here
        </Link>
      </div>
    </main>
  );
}
