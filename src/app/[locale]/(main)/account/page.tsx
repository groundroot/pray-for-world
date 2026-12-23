// /[locale]/account — 내 계정. 로그인하지 않아도 삭제 방법을 볼 수 있어야 한다 (Google Play 계정 삭제 URL).
import type { Metadata } from "next";
import Link from "next/link";
import { LegalLinks } from "@/components/legal-links";
import { DeleteAccount } from "@/features/account/delete-account";
import { getOptionalUser } from "@/lib/auth";
import { getDictionary } from "@/lib/i18n/dictionaries";
import type { Locale } from "@/lib/i18n";

export const dynamic = "force-dynamic";

type Props = {
  params: Promise<{ locale: string }>;
  searchParams: Promise<{ deleted?: string }>;
};

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const dict = await getDictionary((await params).locale as Locale);
  return { title: dict.account.title };
}

export default async function AccountPage({ params, searchParams }: Props) {
  const locale = (await params).locale as Locale;
  const { deleted } = await searchParams;
  const [dict, user] = await Promise.all([getDictionary(locale), getOptionalUser()]);
  const t = dict.account;

  return (
    <main className="mx-auto w-full max-w-[680px] flex-1 px-4 pb-16 pt-8 md:pt-14">
      <h1 className="font-heading text-4xl font-bold leading-tight">{t.title}</h1>
      {deleted && !user ? (
        <p role="status" className="mt-5 text-lg leading-relaxed text-white/85">
          {t.deleted}
        </p>
      ) : (
        user?.email && (
          <p className="mt-5 text-lg text-white/85">
            {t.signedInAs} <span className="break-all font-semibold text-white">{user.email}</span>
          </p>
        )
      )}

      <section className="mt-10">
        <h2 className="font-heading text-xl font-bold">{t.deleteTitle}</h2>
        <p className="mt-3 leading-relaxed text-white/80">{t.deleteBody}</p>
        <p className="mt-3 leading-relaxed text-white/80">{t.deleteKept}</p>
        <p className="mt-3 leading-relaxed text-white/80">{t.appleNote}</p>
        <div className="mt-7">
          {user ? (
            <DeleteAccount locale={locale} dict={t} cancel={dict.common.cancel} />
          ) : (
            !deleted && (
              <p className="leading-relaxed">
                <Link
                  href={`/${locale}/login`}
                  className="font-semibold text-accent underline underline-offset-4"
                >
                  {t.signInFirst}
                </Link>
              </p>
            )
          )}
        </div>
      </section>
      <LegalLinks locale={locale} dict={dict.legal} className="mt-14 border-t border-white/10 pt-6" />
    </main>
  );
}
