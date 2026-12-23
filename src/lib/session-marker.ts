// 로그인 여부만 알리는 표시용 쿠키. 세션 쿠키는 httpOnly라 브라우저가 읽을 수 없다 (SECURITY.md §5).
// 권한 판단에는 쓰지 않는다. 값을 위조해도 헤더의 글자만 바뀐다.
export const SESSION_MARKER = "pfw-signed-in";

export const SESSION_MARKER_OPTIONS = {
  path: "/",
  sameSite: "lax",
  secure: process.env.NODE_ENV === "production",
  maxAge: 60 * 60 * 24 * 400,
} as const;
