import Link from "next/link";
import { cn } from "@/lib/utils";

export function LegalLinks({
  locale,
  dict,
  className,
}: {
  locale: string;
  dict: { privacy: string; terms: string; support: string; account: string };
  className?: string;
}) {
  return (
    <nav className={cn("flex flex-wrap gap-x-6 text-sm text-white/70", className)}>
      {(["privacy", "terms", "support", "account"] as const).map((key) => (
        <Link key={key} href={`/${locale}/${key}`} className="py-2 transition-colors hover:text-white">
          {dict[key]}
        </Link>
      ))}
    </nav>
  );
}
