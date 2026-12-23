// 개인정보처리방침·이용약관·지원 문서 (ko/en). 긴 글이라 messages/*.json과 나눠 둔다.
// 개인정보 처리 방식이 바뀌면(새 제3자, 새 수집 항목, 분석 도구) 이 문서와 스토어 신고를 함께 고친다.
import type { Locale } from "@/lib/i18n/config";

export type LegalSection = { title: string; body?: string[]; list?: string[] };
export type LegalDoc = { title: string; intro: string; sections: LegalSection[] };
export type LegalKind = "privacy" | "terms" | "support";

export const LEGAL: Record<Locale, Record<LegalKind, LegalDoc>> = {
  ko: {
    privacy: {
      title: "개인정보처리방침",
      intro:
        "Pray for World는 나라를 위해 기도하고 그 기록을 남기는 서비스입니다. 필요한 정보만 받고, 기도 기록은 본인만 볼 수 있습니다.",
      sections: [
        {
          title: "수집하는 정보",
          list: [
            "로그인 정보: 이메일 주소와 계정 식별자. Google이나 Apple로 로그인하면 해당 서비스가 보내는 이름과 프로필 사진 주소가 함께 올 수 있습니다.",
            "기도 기록: 기도한 나라, 방식(침묵·읽기), 시작·종료 시각과 시간.",
            "설정: 언어와 시간대.",
            "접속 기록: IP 주소와 브라우저 정보. 서비스를 제공하는 서버 업체가 보안과 장애 대응을 위해 처리합니다.",
          ],
          body: [
            "로그인하지 않아도 나라 정보와 기도제목을 볼 수 있습니다.",
            "정확한 위치, 연락처, 사진, 마이크, 광고 식별자는 수집하지 않습니다. 지구본의 첫 화면과 기도 연결선의 출발지를 맞추기 위해 접속 국가를 확인하지만 저장하지 않습니다.",
          ],
        },
        {
          title: "종교적 신념이 드러날 수 있는 정보",
          body: [
            "기도 기록은 이용자의 신앙을 짐작하게 할 수 있는 민감한 정보입니다. 기도 기록을 본인에게 보여 주는 일에만 쓰고, 광고나 이용자 분석에 쓰지 않으며 판매하지 않습니다.",
          ],
        },
        {
          title: "이용 목적",
          list: ["로그인과 계정 관리", "내 기도 기록과 합계 표시", "오류 대응과 부정 이용 방지"],
        },
        {
          title: "이름 없이 공개되는 기록",
          body: [
            "기도를 저장하면 나라, 방식, 기도한 시간, 저장 시각만 담은 기록이 따로 만들어집니다. 전 세계 기도 현황을 보여 주기 위한 것으로 누구나 볼 수 있습니다. 여기에는 이용자와 연결할 수 있는 정보가 없고, 그래서 계정을 삭제해도 남습니다.",
          ],
        },
        {
          title: "정보를 처리하는 업체와 국외 이전",
          list: [
            "Supabase, Inc. (미국): 로그인과 데이터베이스. 데이터는 일본 도쿄 리전에 저장됩니다.",
            "Vercel Inc. (미국): 웹 서비스 제공과 접속 기록 처리.",
            "Google LLC, Apple Inc. (미국): 해당 방법으로 로그인할 때의 본인 확인.",
          ],
          body: [
            "정보는 서비스를 이용할 때 암호화된 통신으로 전송됩니다. 국외 이전을 원하지 않으면 로그인하지 않고 이용할 수 있습니다. 위 업체 외에는 법령에 따른 경우가 아니면 제공하지 않습니다.",
          ],
        },
        {
          title: "보관과 삭제",
          body: [
            "계정과 기도 기록은 계정을 삭제할 때까지 보관합니다. 내 계정 화면에서 삭제하면 계정, 프로필, 기도 기록이 바로 지워지고 되돌릴 수 없습니다. 백업과 접속 기록은 업체의 보관 기간이 지나면 지워집니다.",
          ],
        },
        {
          title: "쿠키와 기기 저장",
          body: [
            "로그인 상태를 유지하는 쿠키와 언어·화면을 위한 저장 공간만 씁니다. 공개 화면은 오프라인에서도 볼 수 있도록 기기에 저장될 수 있습니다. 광고나 추적용 쿠키는 없습니다.",
          ],
        },
        {
          title: "이용자의 권리",
          body: [
            "본인의 정보를 열람, 정정, 삭제하거나 처리를 멈추도록 요청할 수 있습니다. 삭제는 내 계정 화면에서 직접 할 수 있고, 나머지는 아래 문의처로 요청해 주세요.",
            "만 14세 미만은 계정을 만들 수 없습니다. 만 14세 미만의 정보가 확인되면 삭제합니다.",
          ],
        },
        {
          title: "안전 조치",
          list: ["본인 기록만 읽을 수 있도록 데이터베이스에서 접근 제한", "암호화된 통신(HTTPS)", "관리자 권한 분리"],
        },
      ],
    },
    terms: {
      title: "이용약관",
      intro: "Pray for World를 이용하면 이 약관에 동의하는 것으로 봅니다.",
      sections: [
        {
          title: "서비스",
          body: [
            "나라별 정보와 기도제목, 기도 타이머, 개인 기도 기록을 무료로 제공합니다. 유료 결제나 후원 기능은 없습니다.",
          ],
        },
        {
          title: "계정",
          body: [
            "만 14세 이상이면 계정을 만들 수 있습니다. 계정은 본인만 사용해야 하며, 언제든 내 계정 화면에서 삭제할 수 있습니다.",
          ],
        },
        {
          title: "나라 정보와 기도제목",
          body: [
            "나라 정보는 화면에 표시한 출처와 기준 연도의 자료입니다. 상황이 바뀌면 실제와 다를 수 있으므로 여행, 안전, 법률 판단의 근거로 쓰지 마세요. 지도의 국경선은 정치적 입장을 뜻하지 않습니다.",
          ],
        },
        {
          title: "하지 말아야 할 일",
          list: [
            "서비스를 방해하거나 허락 없이 접근하는 행위",
            "다른 사람의 계정을 사용하는 행위",
            "자료를 특정 나라, 민족, 종교를 향한 혐오에 쓰는 행위",
          ],
        },
        {
          title: "책임과 변경",
          body: [
            "점검, 장애, 외부 업체 사정으로 서비스가 멈출 수 있습니다. 고의나 중대한 과실이 없는 한 무료 서비스 이용으로 생긴 손해를 책임지지 않습니다. 관련 법이 정한 이용자의 권리는 제한하지 않습니다.",
            "약관을 바꿀 때는 시행 7일 전에 이 페이지에 알립니다. 이용자에게 불리한 변경은 30일 전에 알립니다.",
          ],
        },
        { title: "준거법", body: ["이 약관은 대한민국 법을 따릅니다."] },
      ],
    },
    support: {
      title: "도움말과 문의",
      intro: "이용 중 불편한 점이나 잘못된 정보를 발견하면 알려 주세요.",
      sections: [
        {
          title: "로그인이 되지 않아요",
          body: [
            "로그인 메일이 보이지 않으면 스팸함을 확인해 주세요. 메일의 링크는 로그인을 요청한 것과 같은 브라우저에서 열어야 합니다.",
          ],
        },
        {
          title: "기도 기록이 저장되지 않아요",
          body: [
            "기록은 로그인한 상태에서 인터넷에 연결되어 있을 때 저장됩니다. 저장에 실패하면 화면을 닫지 말고 다시 시도해 주세요.",
          ],
        },
        {
          title: "계정을 삭제하고 싶어요",
          body: ["내 계정 화면에서 바로 삭제할 수 있습니다. 로그인할 수 없다면 가입한 이메일로 아래 문의처에 요청해 주세요."],
        },
        {
          title: "잘못된 나라 정보를 발견했어요",
          body: ["나라 이름과 고칠 내용, 확인할 수 있는 출처를 보내 주시면 검토하겠습니다. 현지 신자나 선교사의 이름, 위치, 연락처는 보내지 마세요."],
        },
      ],
    },
  },
  en: {
    privacy: {
      title: "Privacy Policy",
      intro:
        "Pray for World helps you pray for the nations and keep a record of it. We collect only what we need, and only you can see your prayer history.",
      sections: [
        {
          title: "What we collect",
          list: [
            "Sign-in details: your email address and an account identifier. If you sign in with Google or Apple, they may also send your name and profile picture address.",
            "Prayer history: the country, mode (silent or read), start and end time, and duration.",
            "Settings: language and time zone.",
            "Access logs: IP address and browser details, processed by our hosting providers for security and troubleshooting.",
          ],
          body: [
            "You can read country information and prayer topics without signing in.",
            "We do not collect precise location, contacts, photos, microphone audio or advertising identifiers. We check the country you connect from to set the first view of the globe and where the prayer lines start, and we do not store it.",
          ],
        },
        {
          title: "Information that may reveal religious belief",
          body: [
            "Your prayer history can suggest your faith, so we treat it as sensitive. We use it only to show it to you. We never use it for advertising or profiling, and we never sell it.",
          ],
        },
        {
          title: "Why we use it",
          list: ["Signing in and managing your account", "Showing your prayer history and totals", "Fixing errors and preventing abuse"],
        },
        {
          title: "Records made public without your identity",
          body: [
            "When you save a prayer, a separate record is made with only the country, mode, duration and time saved. It is used to show prayer around the world, and anyone can see it. It contains nothing that links it to you, so it remains after you delete your account.",
          ],
        },
        {
          title: "Service providers and international transfer",
          list: [
            "Supabase, Inc. (United States): sign-in and database. Data is stored in the Tokyo, Japan region.",
            "Vercel Inc. (United States): web hosting and access logs.",
            "Google LLC and Apple Inc. (United States): identity checks when you choose to sign in with them.",
          ],
          body: [
            "Information is sent over encrypted connections when you use the service. If you do not want it transferred abroad, you can use the service without signing in. We share it with no one else unless the law requires it.",
          ],
        },
        {
          title: "Keeping and deleting data",
          body: [
            "We keep your account and prayer history until you delete your account. When you delete it on the Account page, your account, profile and prayer history are erased immediately and cannot be recovered. Backups and access logs are erased when our providers' retention periods end.",
          ],
        },
        {
          title: "Cookies and device storage",
          body: [
            "We use only the cookies that keep you signed in and the storage needed to show the app. Public pages may be stored on your device so they work offline. There are no advertising or tracking cookies.",
          ],
        },
        {
          title: "Your rights",
          body: [
            "You may ask to see, correct or delete your information, or ask us to stop processing it. You can delete your account yourself on the Account page. For anything else, use the contact below.",
            "Children under 14 may not create an account. If we learn that we hold information about a child under 14, we delete it.",
          ],
        },
        {
          title: "Security",
          list: ["Database rules that let you read only your own records", "Encrypted connections (HTTPS)", "Separate administrator access"],
        },
      ],
    },
    terms: {
      title: "Terms of Use",
      intro: "By using Pray for World you agree to these terms.",
      sections: [
        {
          title: "The service",
          body: [
            "We provide country information, prayer topics, a prayer timer and a personal prayer history free of charge. There are no purchases or donations.",
          ],
        },
        {
          title: "Your account",
          body: ["You must be at least 14 to create an account. Your account is for you alone, and you can delete it at any time on the Account page."],
        },
        {
          title: "Country information and prayer topics",
          body: [
            "Country information comes from the source and year shown on screen. Situations change, so do not rely on it for travel, safety or legal decisions. Borders on our maps do not express a political position.",
          ],
        },
        {
          title: "What you must not do",
          list: [
            "Disrupt the service or access it without permission",
            "Use another person's account",
            "Use the content to promote hatred toward any nation, people or religion",
          ],
        },
        {
          title: "Liability and changes",
          body: [
            "The service may stop because of maintenance, faults or our providers. Unless we act with intent or gross negligence, we are not liable for loss arising from use of this free service. Nothing here limits rights you have by law.",
            "We announce changes on this page 7 days before they take effect, or 30 days before if they are unfavourable to you.",
          ],
        },
        { title: "Governing law", body: ["These terms are governed by the laws of the Republic of Korea."] },
      ],
    },
    support: {
      title: "Help and Contact",
      intro: "Tell us if something is not working or if you find incorrect information.",
      sections: [
        {
          title: "I can't sign in",
          body: ["If the sign-in email has not arrived, check your spam folder. Open the link in the same browser you used to request it."],
        },
        {
          title: "My prayer was not saved",
          body: ["Prayers are saved when you are signed in and online. If saving fails, keep the screen open and try again."],
        },
        {
          title: "I want to delete my account",
          body: ["You can delete it straight away on the Account page. If you cannot sign in, write to the contact below from the email address you signed up with."],
        },
        {
          title: "I found incorrect country information",
          body: ["Send us the country, the correction and a source we can check. Please do not send names, locations or contact details of local believers or missionaries."],
        },
      ],
    },
  },
};
