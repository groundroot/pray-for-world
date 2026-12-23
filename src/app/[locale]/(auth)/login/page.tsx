// /[locale]/login — 로그인 페이지
import type { Metadata } from "next";
import Link from "next/link";
import { redirect } from "next/navigation";
import { BrandMark } from "@/components/brand-mark";
import { Horizon } from "@/components/horizon";
import { LegalLinks } from "@/components/legal-links";
import { createClient } from "@/lib/supabase/server";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { LoginForm } from "@/features/auth/login-form";
import type { Locale } from "@/lib/i18n";

export const metadata: Metadata = { title: "Login" };

export default async function LoginPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const dict = await getDictionary(locale as Locale);

  // 이미 로그인했으면 대시보드로
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (user) redirect(`/${locale}/dashboard`);

  return (
    <main className="relative flex min-h-dvh flex-1 flex-col items-center overflow-hidden px-4 pb-[22dvh]">
      <Horizon priority className="h-[42dvh] min-h-[300px]" />
      <Link
        href={`/${locale}`}
        className="relative flex items-center gap-2.5 self-start rounded-sm pb-4 pt-[calc(1rem+env(safe-area-inset-top))] font-heading text-base font-bold md:px-4"
      >
        <BrandMark className="size-7" />
        {dict.brand.name}
      </Link>
      <div className="relative my-auto w-full max-w-sm">
        <h1 className="text-center font-heading text-3xl font-bold leading-snug">{dict.login.title}</h1>
        <p className="mb-8 mt-3 text-center text-white/80">{dict.login.subtitle}</p>
        <LoginForm locale={locale as Locale} dict={dict.login} />
        <LegalLinks locale={locale} dict={dict.legal} className="mt-6 justify-center" />
      </div>
    </main>
  );
}
