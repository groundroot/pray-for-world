// [locale]/(admin) 레이아웃 — 관리자 페이지용 최소 레이아웃
import Link from "next/link";

export default async function AdminLayout({
  children,
  params,
}: {
  children: React.ReactNode;
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  return (
    <>
      <header className="border-b">
        <div className="mx-auto flex w-full max-w-3xl items-center justify-between px-4 py-3">
          <span className="text-sm font-semibold">Admin</span>
          <Link
            href={`/${locale}/world`}
            className="text-sm text-muted-foreground hover:text-foreground"
          >
            ← World
          </Link>
        </div>
      </header>
      {children}
    </>
  );
}
