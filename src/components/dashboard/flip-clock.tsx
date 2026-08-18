"use client";

// flip-clock — 대시보드 하단 시계 (OV-04)
//
// 보는 사람의 현지 시각. 서버 시간도 IP 추정도 아니고 브라우저 시스템 시간대를 그대로 쓴다.
// 판은 다른 패널과 같은 .panel 글래스이고, 숫자 카드는 그 위에 얹은 반투명 판이다.
// 카드마다 backdrop-filter를 걸면 블러 표면이 6개가 되므로 바깥 패널 하나만 흐린다.
import { useEffect, useState } from "react";

const pad = (n: number) => String(n).padStart(2, "0");

/** 접힘 전체 길이(ms). globals.css의 .fc-fold-* 애니메이션과 같아야 한다. */
const FLIP_MS = 520;

/**
 * 한 자리. 값이 바뀔 때 네 장을 겹친다.
 *   정적 위  = 새 값의 윗면 (접히는 판 뒤에서 미리 드러난다)
 *   정적 아래 = 옛 값의 아랫면 (새 아랫면이 덮을 때까지 남는다)
 *   접힘 위  = 옛 값의 윗면 — 아래로 접힌다
 *   접힘 아래 = 새 값의 아랫면 — 펴진다
 */
function FlipDigit({ value }: { value: string }) {
  const [state, setState] = useState({ cur: value, prev: value, seq: 0 });

  // prop이 바뀌면 렌더 중에 상태를 맞춘다 (React 공식 "state 조정" 패턴).
  // 이펙트로 하면 한 프레임 늦게 접혀서 초 단위로 티가 난다.
  if (state.cur !== value) {
    setState({ cur: value, prev: state.cur, seq: state.seq + 1 });
  }
  const { cur, prev, seq } = state;

  // 접힘이 끝나면 정적 아랫면도 새 숫자로 맞추고 접힘 판을 걷는다.
  // 이걸 안 하면 아랫면이 옛 숫자를 계속 들고 있어서, 판이 투명한 순간
  // 두 숫자가 겹쳐 보인다 (실제로 그렇게 깨져 보였다).
  // 타이머로 하는 이유: prefers-reduced-motion이면 animationend가 오지 않는다.
  useEffect(() => {
    if (seq === 0) return;
    const t = setTimeout(
      () => setState((s) => (s.prev === s.cur ? s : { ...s, prev: s.cur, seq: 0 })),
      FLIP_MS + 40
    );
    return () => clearTimeout(t);
  }, [seq]);

  return (
    <div className="fc-unit">
      <div className="fc-face fc-top">
        <span>{cur}</span>
      </div>
      <div className="fc-face fc-bottom">
        <span>{prev}</span>
      </div>
      {/* 접히는 두 장은 반드시 .fc-unit의 직속 자식이어야 한다 —
          CSS perspective는 직속 자식에게만 걸린다. 한 겹 감싸면 원근이 사라져
          접히는 대신 납작하게 눌리며 깨져 보인다.
          key가 바뀌어야 애니메이션이 처음부터 다시 돈다. */}
      {seq > 0 && (
        <div className="fc-face fc-top fc-fold-top" key={`t${seq}`}>
          <span>{prev}</span>
        </div>
      )}
      {seq > 0 && (
        <div className="fc-face fc-bottom fc-fold-bottom" key={`b${seq}`}>
          <span>{cur}</span>
        </div>
      )}
    </div>
  );
}

function Group({ text }: { text: string }) {
  return (
    <div className="fc-group">
      {text.split("").map((d, i) => (
        <FlipDigit key={i} value={d} />
      ))}
    </div>
  );
}

export function FlipClock({ locale, className }: { locale: string; className?: string }) {
  // 서버에는 "지금"이 없다. 마운트 전에는 아무것도 그리지 않아야 하이드레이션이 어긋나지 않는다.
  const [now, setNow] = useState<Date | null>(null);

  useEffect(() => {
    const update = () => setNow(new Date());
    update();
    // 초가 바뀌는 순간에 맞춰 깨운다 — 1초 간격으로 돌리면 경계에서 한 박자 밀린다
    let timer: ReturnType<typeof setTimeout>;
    const schedule = () => {
      timer = setTimeout(() => {
        update();
        schedule();
      }, 1000 - (Date.now() % 1000));
    };
    schedule();
    return () => clearTimeout(timer);
  }, []);

  if (!now) return null;

  const tz = Intl.DateTimeFormat().resolvedOptions().timeZone;
  const date = new Intl.DateTimeFormat(locale === "ko" ? "ko-KR" : "en-US", {
    month: "short",
    day: "numeric",
    weekday: "short",
  }).format(now);

  return (
    <div className={`panel flex flex-col items-center gap-2 px-4 py-3 ${className ?? ""}`}>
      <div className="fc-clock">
        <Group text={pad(now.getHours())} />
        <span className="fc-sep">:</span>
        <Group text={pad(now.getMinutes())} />
        <span className="fc-sep">:</span>
        <Group text={pad(now.getSeconds())} />
      </div>
      <p className="panel-label">
        {date}
        {tz ? ` · ${tz.replace(/_/g, " ")}` : ""}
      </p>
    </div>
  );
}
