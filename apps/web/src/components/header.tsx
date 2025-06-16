export function Header({ name }: { name: string }) {
  return (
    <p className="hidden text-center text-xs tracking-widest text-row-ink/40 md:block">{name}</p>
  );
}
