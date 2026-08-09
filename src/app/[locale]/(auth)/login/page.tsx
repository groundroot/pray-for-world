// /[locale]/login — 로그인 페이지
import type { Metadata } from "next";
import { redirect } from "next/navigation";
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
    <main className="flex flex-1 flex-col items-center justify-center px-6 py-16">
      <h1 className="text-2xl font-semibold">{dict.login.title}</h1>
      <p className="mb-8 mt-2 text-muted-foreground">{dict.login.subtitle}</p>
      <LoginForm locale={locale as Locale} dict={dict.login} />
    </main>
  );
}
