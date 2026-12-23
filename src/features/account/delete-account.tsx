"use client";

import { useActionState, useState } from "react";
import { deleteAccount } from "@/features/auth/actions";
import type { Locale } from "@/lib/i18n/config";

type Dict = {
  delete: string;
  confirmQuestion: string;
  confirmDelete: string;
  deleting: string;
  deleteFailed: string;
};

export function DeleteAccount({ locale, dict, cancel }: { locale: Locale; dict: Dict; cancel: string }) {
  const [asking, setAsking] = useState(false);
  const [state, action, pending] = useActionState(deleteAccount.bind(null, locale), { error: false });
  const line = "h-12 rounded-full border px-6 text-base transition-colors disabled:opacity-60";

  if (!asking) {
    return (
      <button
        type="button"
        onClick={() => setAsking(true)}
        className={`${line} border-white/25 hover:border-white/60`}
      >
        {dict.delete}
      </button>
    );
  }
  return (
    <form action={action}>
      <p className="font-semibold">{dict.confirmQuestion}</p>
      <div className="mt-4 flex flex-wrap gap-3">
        <button
          type="submit"
          disabled={pending}
          className={`${line} border-transparent bg-[#B93A34] font-semibold text-white hover:bg-[#C9473F]`}
        >
          {pending ? dict.deleting : dict.confirmDelete}
        </button>
        <button
          type="button"
          disabled={pending}
          onClick={() => setAsking(false)}
          className={`${line} border-white/25 hover:border-white/60`}
        >
          {cancel}
        </button>
      </div>
      <p role="status" className="mt-4 text-[#FFB4A8] empty:hidden">
        {state.error && !pending ? dict.deleteFailed : null}
      </p>
    </form>
  );
}
