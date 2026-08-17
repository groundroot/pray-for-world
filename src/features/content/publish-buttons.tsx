// publish-buttons — draft 콘텐츠 게시 버튼 (클라이언트, 서버 액션 호출)
"use client";

import { useTransition } from "react";
import { publishCountryDetail, publishCountryGeo } from "@/features/content/actions";
import { Button } from "@/components/ui/button";

export function PublishButtons({
  locale,
  type,
  id,
  countryCode,
  label,
}: {
  locale: string;
  type: "detail" | "geo";
  id: string;
  countryCode: string;
  label: string;
}) {
  const [pending, startTransition] = useTransition();

  const publish = () => {
    startTransition(async () => {
      if (type === "detail") {
        await publishCountryDetail(locale as "ko" | "en", id, countryCode);
      } else {
        await publishCountryGeo(locale as "ko" | "en", id, countryCode);
      }
    });
  };

  return (
    <Button size="sm" variant="default" disabled={pending} onClick={publish}>
      {pending ? "..." : label}
    </Button>
  );
}
