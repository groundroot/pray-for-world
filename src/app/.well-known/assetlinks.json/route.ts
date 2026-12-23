// Android 앱(TWA)이 이 사이트의 주인임을 증명한다. 지문은 Play Console의 앱 서명 키에서 가져온다.
import { NextResponse } from "next/server";

export const dynamic = "force-static";

export function GET() {
  const packageName = process.env.ANDROID_PACKAGE_NAME;
  const fingerprints = (process.env.ANDROID_CERT_SHA256 ?? "").split(",").map((v) => v.trim()).filter(Boolean);
  if (!packageName || fingerprints.length === 0) return NextResponse.json([]);
  return NextResponse.json([
    {
      relation: ["delegate_permission/common.handle_all_urls"],
      target: { namespace: "android_app", package_name: packageName, sha256_cert_fingerprints: fingerprints },
    },
  ]);
}
