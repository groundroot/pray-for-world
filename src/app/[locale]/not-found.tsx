// 404 — not-found는 params를 받지 못하므로 두 언어의 문구를 넘기고 주소로 고른다
import { NotFoundView } from "@/components/not-found-view";
import { getDictionary } from "@/lib/i18n/dictionaries";

export default async function NotFound() {
  const [ko, en] = await Promise.all([getDictionary("ko"), getDictionary("en")]);
  return <NotFoundView copy={{ ko: ko.common, en: en.common }} />;
}
