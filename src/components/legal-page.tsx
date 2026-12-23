// legal-page — 개인정보처리방침·이용약관·지원 문서의 공통 화면
import { LEGAL, type LegalKind } from "@/content/legal";
import { OPERATOR } from "@/lib/operator";
import type { Locale } from "@/lib/i18n/config";
import type { getDictionary } from "@/lib/i18n/dictionaries";
import { LegalLinks } from "@/components/legal-links";

type Dict = Awaited<ReturnType<typeof getDictionary>>["legal"];

export function LegalPage({ kind, locale, dict }: { kind: LegalKind; locale: Locale; dict: Dict }) {
  const doc = LEGAL[locale][kind];
  return (
    <main className="mx-auto w-full max-w-[680px] flex-1 px-4 pb-16 pt-8 md:pt-14">
      <h1 className="font-heading text-4xl font-bold leading-tight">{doc.title}</h1>
      <p className="mt-5 text-lg leading-relaxed text-white/85">{doc.intro}</p>
      {doc.sections.map((section) => (
        <section key={section.title} className="mt-10">
          <h2 className="font-heading text-xl font-bold">{section.title}</h2>
          {section.list && (
            <ul className="mt-3 list-disc space-y-2 pl-5 leading-relaxed text-white/80 marker:text-white/40">
              {section.list.map((item) => (
                <li key={item}>{item}</li>
              ))}
            </ul>
          )}
          {section.body?.map((p) => (
            <p key={p} className="mt-3 leading-relaxed text-white/80">
              {p}
            </p>
          ))}
        </section>
      ))}
      <section className="mt-10">
        <h2 className="font-heading text-xl font-bold">{dict.contact}</h2>
        <p className="mt-3 leading-relaxed text-white/80">
          {dict.operator}: {OPERATOR.name ?? dict.pending}
          <br />
          {dict.email}:{" "}
          {OPERATOR.email ? (
            <a href={`mailto:${OPERATOR.email}`} className="underline underline-offset-4 hover:text-white">
              {OPERATOR.email}
            </a>
          ) : (
            dict.pending
          )}
        </p>
        {kind !== "support" && (
          <p className="mt-3 text-sm text-white/65">
            {dict.effective}: {OPERATOR.effectiveDate ?? dict.pending}
          </p>
        )}
      </section>
      <LegalLinks locale={locale} dict={dict} className="mt-14 border-t border-white/10 pt-6" />
    </main>
  );
}
