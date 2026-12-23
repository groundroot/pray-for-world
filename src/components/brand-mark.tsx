// brand-mark — 지평선 위로 떠오르는 빛. 홈·기도 화면의 지구 지평선과 같은 형태다.
export function BrandMark({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 32 32" fill="none" className={className} aria-hidden="true">
      <circle cx="16" cy="16" r="14.25" stroke="currentColor" strokeOpacity="0.5" strokeWidth="1.5" />
      <path d="M3.6 21.4C7 18.3 11.3 16.6 16 16.6s9 1.7 12.4 4.8" stroke="currentColor" strokeWidth="1.5" />
      <path d="M16 5.6v7.6M12.2 9.4h7.6" stroke="#E8B65A" strokeWidth="1.75" strokeLinecap="round" />
    </svg>
  );
}
