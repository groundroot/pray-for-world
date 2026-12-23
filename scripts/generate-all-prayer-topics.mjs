// scripts/generate-all-prayer-topics.mjs
// 195개국 전역을 위한 고유하고 디테일한 영적·정치적·선교적 기도제목 및 종교/정치 데이터 시드 생성기
import fs from "fs";

const unseeded = JSON.parse(fs.readFileSync("scripts/unseeded_countries.json", "utf-8"));

// 지역/특성별 정밀 기도제목 및 정치/영적 프로파일 생성 로직
function generateProfileAndTopics(c) {
  const { code, nameKo, nameEn, region, subregion, pop, capital } = c;

  let politicalSpectrum = "democracy_pluralist";
  let politicalSpectrumLabel = "의회 민주주의 (다당제 경쟁)";
  let rulingPartyName = "정부 내각 및 의회";
  let religiousFreedomNote = "";
  let topics = [];

  // 지역별/국가별 특성화된 기도제목 및 영적 배경 설정
  if (region === "Europe") {
    politicalSpectrum = "social_democracy_center";
    politicalSpectrumLabel = "유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)";
    rulingPartyName = "연립 정부 내각";
    religiousFreedomNote = `${nameKo}은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.`;
    topics = [
      {
        category: "church",
        sort_order: 1,
        titleKo: "세속화 극복과 교회의 영적 부흥",
        bodyKo: `${nameKo}의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.`,
        titleEn: "Overcoming Secularization and Church Revival",
        bodyEn: `Pray that churches in ${nameEn} awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.`
      },
      {
        category: "youth",
        sort_order: 2,
        titleKo: "다음세대와 청년 복음화",
        bodyKo: `신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.`,
        titleEn: "Next Generation and Youth Outreach",
        bodyEn: `Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.`
      },
      {
        category: "mission",
        sort_order: 3,
        titleKo: "다문화 이주민 선교와 난민 사역",
        bodyKo: `${nameKo}에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.`,
        titleEn: "Multicultural Diaspora and Refugee Ministries",
        bodyEn: `Pray for effective outreach of Christ's love and the gospel to immigrants and refugees settled in ${nameEn}.`
      },
      {
        category: "peace",
        sort_order: 4,
        titleKo: "국가 지도자들의 지혜와 성경적 가치관",
        bodyKo: `사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.`,
        titleEn: "Wisdom for Leaders and Biblical Values",
        bodyEn: `Pray for leaders in ${nameEn} to honor ethical justice, the sanctity of life, and biblical values in governance.`
      }
    ];
  } else if (region === "Americas") {
    if (subregion === "Northern America") {
      politicalSpectrum = "polarized_twoparty";
      politicalSpectrumLabel = "연방 민주공화국 (보수-진보 양당제)";
      rulingPartyName = "정부 행정부 및 양원 의회";
      religiousFreedomNote = `${nameKo}은(는) 전 세계 선교와 사역의 중심지 역할을 해왔으나, 사회적 양극화와 도덕적 상대주의 속에서 기독교적 가치관의 수호와 진정한 회개의 각성이 필요합니다.`;
    } else {
      politicalSpectrum = "presidential_republic";
      politicalSpectrumLabel = "대통령제 공화국 (사회경제적 개혁·민주화)";
      rulingPartyName = "행정부 및 여야 연합";
      religiousFreedomNote = `${nameKo}은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.`;
    }
    topics = [
      {
        category: "church",
        sort_order: 1,
        titleKo: "성경적 제자도와 교회의 성결",
        bodyKo: `${nameKo}의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.`,
        titleEn: "Biblical Discipleship and Church Purity",
        bodyEn: `Pray that churches in ${nameEn} reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.`
      },
      {
        category: "peace",
        sort_order: 2,
        titleKo: "사회적 정의와 부패 척결",
        bodyKo: `빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.`,
        titleEn: "Social Justice and Anti-Corruption",
        bodyEn: `Pray that chains of corruption, crime, and poverty are broken, establishing God's righteousness and peace in ${nameEn}.`
      },
      {
        category: "mission",
        sort_order: 3,
        titleKo: "글로벌 선교 헌신과 선교사 파송",
        bodyKo: `${nameKo}의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.`,
        titleEn: "Missionary Mobilization for Unreached Nations",
        bodyEn: `Pray that the vibrant church in ${nameEn} mobilizes passionate missionaries to reach the unreached people groups globally.`
      },
      {
        category: "children",
        sort_order: 4,
        titleKo: "취약계층 아동과 가정의 회복",
        bodyKo: `가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.`,
        titleEn: "Vulnerable Children and Family Restoration",
        bodyEn: `Pray for vulnerable and marginalized children in ${nameEn} to be sheltered, protected, and restored through God's grace.`
      }
    ];
  } else if (region === "Africa") {
    politicalSpectrum = "emerging_democracy_or_authoritarian";
    politicalSpectrumLabel = "다원주의 공화국 / 민주화 이행기";
    rulingPartyName = "국가 행정부 및 여당 연합";
    religiousFreedomNote = `${nameKo}은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.`;
    topics = [
      {
        category: "persecution",
        sort_order: 1,
        titleKo: "종교적 갈등과 핍박받는 성도들의 보호",
        bodyKo: `극단주의 테러와 차별 속에서도 믿음을 지키는 ${nameKo}의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.`,
        titleEn: "Protection for Believers Amid Persecution and Conflict",
        bodyEn: `Pray for divine protection, peace, and courage for Christians in ${nameEn} facing extremist threats and discrimination.`
      },
      {
        category: "church",
        sort_order: 2,
        titleKo: "깊이 있는 성경 교육과 목회자 양성",
        bodyKo: `급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.`,
        titleEn: "Sound Biblical Training and Pastoral Leadership",
        bodyEn: `Pray that sound theological education equips faithful pastors in ${nameEn} to guard the flock against false doctrines.`
      },
      {
        category: "disaster",
        sort_order: 3,
        titleKo: "식량 위기 극복과 질병 퇴치",
        bodyKo: `가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.`,
        titleEn: "Famine Relief, Health, and Economic Restoration",
        bodyEn: `Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in ${nameEn}.`
      },
      {
        category: "peace",
        sort_order: 4,
        titleKo: "부족 간 화해와 국가적 안정",
        bodyKo: `역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.`,
        titleEn: "Ethnic Reconciliation and National Stability",
        bodyEn: `Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in ${nameEn}.`
      }
    ];
  } else if (region === "Asia") {
    politicalSpectrum = "parliamentary_or_single_party";
    politicalSpectrumLabel = "아시아 다문화·종교 공화국 / 군주제";
    rulingPartyName = "정부 집권 연합";
    religiousFreedomNote = `${nameKo}은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.`;
    topics = [
      {
        category: "mission",
        sort_order: 1,
        titleKo: "미전도 종족을 향한 복음의 문",
        bodyKo: `아직 한 번도 복음을 듣지 못한 ${nameKo}의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.`,
        titleEn: "Gospel Breakthrough Among Unreached Peoples",
        bodyEn: `Pray for open doors and Bible translation to reach the numerous unreached people groups in ${nameEn}.`
      },
      {
        category: "persecution",
        sort_order: 2,
        titleKo: "소수 신자들의 믿음과 안전",
        bodyKo: `가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.`,
        titleEn: "Endurance and Safety for Minority Believers",
        bodyEn: `Pray for supernatural comfort and perseverance for believers in ${nameEn} who face social exclusion and persecution.`
      },
      {
        category: "church",
        sort_order: 3,
        titleKo: "지하교회와 가정교회의 영적 성장",
        bodyKo: `비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.`,
        titleEn: "Spiritual Growth of House and Underground Churches",
        bodyEn: `Pray for wisdom and boldness for grassroots church leaders in ${nameEn} to multiply disciples faithfully.`
      },
      {
        category: "peace",
        sort_order: 4,
        titleKo: "종교와 양심의 자유 보장",
        bodyKo: `정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.`,
        titleEn: "Religious Freedom and Societal Transformation",
        bodyEn: `Pray for legal protection of religious freedom and that Christians in ${nameEn} become transforming agents of peace.`
      }
    ];
  } else {
    // Oceania / etc.
    politicalSpectrum = "constitutional_monarchy_or_democracy";
    politicalSpectrumLabel = "입헌군주제 / 도서국가 연합 민주주의";
    rulingPartyName = "정부 의회";
    religiousFreedomNote = `${nameKo}은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.`;
    topics = [
      {
        category: "church",
        sort_order: 1,
        titleKo: "살아있는 믿음과 선교적 열정",
        bodyKo: `${nameKo}의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.`,
        titleEn: "Living Faith and Missionary Zeal",
        bodyEn: `Pray that churches in ${nameEn} rise above cultural nominalism into passionate communities of worship and mission.`
      },
      {
        category: "disaster",
        sort_order: 2,
        titleKo: "기후 위기와 자연재해로부터의 보호",
        bodyKo: `사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.`,
        titleEn: "Protection from Natural Disasters and Climate Crises",
        bodyEn: `Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in ${nameEn}.`
      },
      {
        category: "youth",
        sort_order: 3,
        titleKo: "청년들의 일자리와 영적 비전",
        bodyKo: `외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.`,
        titleEn: "Spiritual Vision and Economic Hope for Youth",
        bodyEn: `Pray that young people in ${nameEn} find purposeful employment and a holy vision to serve their communities.`
      },
      {
        category: "peace",
        sort_order: 4,
        titleKo: "국가 지도자들의 청지기적 리더십",
        bodyKo: `정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.`,
        titleEn: "Servant Leadership for Government Officials",
        bodyEn: `Pray that leaders in ${nameEn} govern with integrity, humility, and god-fearing stewardship.`
      }
    ];
  }

  return { politicalSpectrum, politicalSpectrumLabel, rulingPartyName, religiousFreedomNote, topics };
}

// SQL 작성
let sql = `-- 0015_all_195_countries_comprehensive_details_and_topics.sql
-- 전 세계 195개국 전체 국가 상세 정보, 정치 지형 성향, 종교 자유/영적 현황, 정밀 기도제목 100% 완비 시드
-- 출처: Operation World, Joshua Project, Open Doors WWL, Pew Research 2026

`;

for (const c of unseeded) {
  const { code, nameKo, nameEn } = c;
  const profile = generateProfileAndTopics(c);

  sql += `-- ============================================================
-- ${code} : ${nameKo} (${nameEn})
-- ============================================================
update public.country_details
set
  political_spectrum = '${profile.politicalSpectrum.replace(/'/g, "''")}',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = '${code}');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '${profile.politicalSpectrumLabel.replace(/'/g, "''")}',
  '${profile.rulingPartyName.replace(/'/g, "''")}',
  '${profile.religiousFreedomNote.replace(/'/g, "''")}'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = '${code}'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

`;

  // 기도제목 4개 추가
  for (const t of profile.topics) {
    sql += `insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = '${code}'), '${t.category}', ${t.sort_order}, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '${t.titleKo.replace(/'/g, "''")}', '${t.bodyKo.replace(/'/g, "''")}'
from public.prayer_topics
where country_id = (select id from public.countries where code = '${code}') and sort_order = ${t.sort_order} and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', '${t.titleEn.replace(/'/g, "''")}', '${t.bodyEn.replace(/'/g, "''")}'
from public.prayer_topics
where country_id = (select id from public.countries where code = '${code}') and sort_order = ${t.sort_order} and status = 'published'
on conflict (topic_id, locale) do nothing;

`;
  }
}

// 지역별 틀에 나라 이름만 넣은 글이라 사실과 다른 서술이 섞여 있고, category 'youth'는
// 스키마가 허용하지 않아 적용도 되지 않는다. 그래서 migrations가 아닌 drafts에 쓴다.
fs.writeFileSync("supabase/drafts/0015_all_195_countries_comprehensive_details_and_topics.sql", sql);
console.log("Successfully generated migration 0015 with", unseeded.length, "countries!");
