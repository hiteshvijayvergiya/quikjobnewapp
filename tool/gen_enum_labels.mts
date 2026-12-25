// Generates lib/core/config/enum_labels.g.dart: the enum labels in every app language except English, taken from the
// website's word files so both show the same words. English comes from the API (/v1/meta/enums).
//
// From the app folder, with the website next to it:
//   node ../quikjobnew/api/node_modules/tsx/dist/cli.mjs --tsconfig ../quikjobnew/web/tsconfig.json tool/gen_enum_labels.mts
//   dart format -l 140 lib/core/config/enum_labels.g.dart
import { existsSync, writeFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { pathToFileURL } from 'node:url';

const src = resolve('../quikjobnew/web/src');
const LANGS = ['hi', 'hi_Latn', 'bn', 'te', 'mr', 'ta', 'gu', 'kn', 'ml', 'pa', 'ur'];

/** Word folder, exported table, then the enum each of its fields names. */
const SOURCES: [string, string, Record<string, string>][] = [
  ['lib/jobs/text-words', 'JOB_LABELS', {
    JobStatus: 'status', EmploymentType: 'type', WorkMode: 'workMode', HiringType: 'hiringType', SalaryPeriod: 'salaryPeriod', Education: 'education',
    JobPerk: 'perk', JobDocument: 'document', InterviewStep: 'interviewStep', QuestionType: 'questionType', JobSort: 'sort', AlertFrequency: 'frequency',
    ApplicationStage: 'stage', CompanyKind: 'companyKind', CompanySize: 'companySize', HiringDetail: 'hiringField', NoticePeriod: 'noticePeriod',
  }],
  ['lib/chats/text-words', 'CHAT_LABELS', {
    ChatInboxFilter: 'filter', ChatSubjectType: 'subject', ChatOfferStatus: 'offerStatus', ChatOfferAction: 'offerAction', ChatSystemEvent: 'system',
    ChatReportReason: 'report', ChatRiskFlag: 'risk',
  }],
  ['lib/local-jobs/text-words', 'LJ_LABELS', {
    LocalJobPostType: 'postType', LocalJobStatus: 'status', LocalJobPayPeriod: 'payPeriod', LocalJobShift: 'shift', LocalJobSort: 'sort',
    LocalJobReportReason: 'reportReason', LocalJobRejectReason: 'rejectReason',
  }],
  ['components/listings/text-words', 'MARKET_LABELS', {
    Vertical: 'vertical', ListingStatus: 'status', ListingSort: 'sort', ListingPriceType: 'priceType', ListingPricePer: 'pricePer', ListingSellerKind: 'sellerKind',
    ListingRejectReason: 'rejectReason', ListingSoldWhere: 'soldWhere', ProjectStatus: 'projectStatus', PostedWithin: 'postedWithin',
  }],
  ['components/account/text-words', 'ACCOUNT_LABELS', {
    AccountType: 'accountType', ClientKind: 'client', NotificationTopic: 'topic', NotificationChannel: 'channel', PrivacyOption: 'privacy',
    CoinEarnType: 'earn', InviteStatus: 'inviteStatus', InviteRejectReason: 'inviteReject',
    RestrictionKind: 'limitKind', RestrictionReason: 'limitReason', AppealStatus: 'appealStatus',
  }],
  ['components/trust/text-words', 'TRUST_LABELS', {
    VerificationKind: 'kind', VerificationStatus: 'status', VerificationReason: 'reason', IdentityDocument: 'document', ReviewRelation: 'relation',
    ReviewStatus: 'reviewStatus', ReviewHideReason: 'hideReason', ReviewReportReason: 'report',
  }],
  ['components/tools/text-words', 'TOOLS_TEXT', { ToolBadge: 'badge' }],
  ['components/games/text-words', 'HUB_TEXT', { GameDifficulty: 'difficulty' }],
];

/** Labels only the app shows: the code screen's title by purpose, then the call button. */
const OTP = ['verify_email', 'verify_phone', 'change_email', 'change_phone', 'login', 'password_reset', 'magic_link'];
const APP_ONLY: Record<string, string[]> = {
  hi: ['ईमेल सत्यापित करें', 'मोबाइल नंबर सत्यापित करें', 'ईमेल बदलें', 'मोबाइल नंबर बदलें', 'कोड से लॉग इन करें', 'पासवर्ड रीसेट करें', 'ईमेल लिंक से साइन इन करें', 'कॉल करें'],
  hi_Latn: ['Email verify karein', 'Mobile number verify karein', 'Email badlein', 'Mobile number badlein', 'Code se log in karein', 'Password reset karein', 'Email link se sign in karein', 'Call karein'],
  bn: ['ইমেল যাচাই করুন', 'মোবাইল নম্বর যাচাই করুন', 'ইমেল বদলান', 'মোবাইল নম্বর বদলান', 'কোড দিয়ে লগ ইন করুন', 'পাসওয়ার্ড রিসেট করুন', 'ইমেল লিংক দিয়ে সাইন ইন করুন', 'কল করুন'],
  te: ['ఇమెయిల్ ధృవీకరించండి', 'మొబైల్ నంబర్ ధృవీకరించండి', 'ఇమెయిల్ మార్చండి', 'మొబైల్ నంబర్ మార్చండి', 'కోడ్‌తో లాగిన్ చేయండి', 'పాస్‌వర్డ్ రీసెట్ చేయండి', 'ఈమెయిల్ లింక్‌తో సైన్ ఇన్ చేయండి', 'కాల్ చేయండి'],
  mr: ['ईमेल पडताळा', 'मोबाइल नंबर पडताळा', 'ईमेल बदला', 'मोबाइल नंबर बदला', 'कोडने लॉग इन करा', 'पासवर्ड रीसेट करा', 'ईमेल लिंकने साइन इन करा', 'कॉल करा'],
  ta: ['மின்னஞ்சலைச் சரிபார்க்கவும்', 'மொபைல் எண்ணைச் சரிபார்க்கவும்', 'மின்னஞ்சலை மாற்றவும்', 'மொபைல் எண்ணை மாற்றவும்', 'குறியீடு மூலம் உள்நுழையவும்', 'கடவுச்சொல்லை மீட்டமைக்கவும்', 'மின்னஞ்சல் இணைப்பு மூலம் உள்நுழையவும்', 'அழைக்கவும்'],
  gu: ['ઇમેઇલ ચકાસો', 'મોબાઇલ નંબર ચકાસો', 'ઇમેઇલ બદલો', 'મોબાઇલ નંબર બદલો', 'કોડથી લૉગ ઇન કરો', 'પાસવર્ડ રીસેટ કરો', 'ઇમેઇલ લિંકથી સાઇન ઇન કરો', 'કૉલ કરો'],
  kn: ['ಇಮೇಲ್ ಪರಿಶೀಲಿಸಿ', 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಪರಿಶೀಲಿಸಿ', 'ಇಮೇಲ್ ಬದಲಿಸಿ', 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ಬದಲಿಸಿ', 'ಕೋಡ್ ಬಳಸಿ ಲಾಗ್ ಇನ್ ಮಾಡಿ', 'ಪಾಸ್‌ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ', 'ಇಮೇಲ್ ಲಿಂಕ್ ಮೂಲಕ ಸೈನ್ ಇನ್ ಮಾಡಿ', 'ಕರೆ ಮಾಡಿ'],
  ml: ['ഇമെയിൽ സ്ഥിരീകരിക്കുക', 'മൊബൈൽ നമ്പർ സ്ഥിരീകരിക്കുക', 'ഇമെയിൽ മാറ്റുക', 'മൊബൈൽ നമ്പർ മാറ്റുക', 'കോഡ് ഉപയോഗിച്ച് ലോഗിൻ ചെയ്യുക', 'പാസ്‌വേഡ് റീസെറ്റ് ചെയ്യുക', 'ഇമെയിൽ ലിങ്ക് വഴി സൈൻ ഇൻ ചെയ്യുക', 'വിളിക്കുക'],
  pa: ['ਈਮੇਲ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ', 'ਮੋਬਾਈਲ ਨੰਬਰ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ', 'ਈਮੇਲ ਬਦਲੋ', 'ਮੋਬਾਈਲ ਨੰਬਰ ਬਦਲੋ', 'ਕੋਡ ਨਾਲ ਲੌਗ ਇਨ ਕਰੋ', 'ਪਾਸਵਰਡ ਰੀਸੈੱਟ ਕਰੋ', 'ਈਮੇਲ ਲਿੰਕ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ', 'ਕਾਲ ਕਰੋ'],
  ur: ['ای میل کی تصدیق کریں', 'موبائل نمبر کی تصدیق کریں', 'ای میل تبدیل کریں', 'موبائل نمبر تبدیل کریں', 'کوڈ سے لاگ اِن کریں', 'پاس ورڈ ری سیٹ کریں', 'ای میل لنک سے سائن اِن کریں', 'کال کریں'],
};

const load = (path: string) => import(pathToFileURL(path).href) as Promise<Record<string, Record<string, unknown>>>;
const dartString = (v: string) => `'${v.replaceAll('\\', '\\\\').replaceAll("'", "\\'").replaceAll('$', '\\$').replaceAll('\n', '\\n')}'`;

const blog = ((await load(`${src}/components/blog/text.tsx`)) as Record<string, Record<string, { sort: Record<string, string> }>>)['BLOG_TEXT'];
if (!blog) throw new Error('BLOG_TEXT not found');
const training = ((await load(`${src}/components/training/text.ts`)) as Record<string, Record<string, { level: Record<string, string> }>>)['TRAINING_TEXT'];
if (!training) throw new Error('TRAINING_TEXT not found');

const out: string[] = [];
for (const lang of LANGS) {
  const enums: Record<string, Record<string, string>> = {
    BlogSort: blog[lang]!.sort,
    CourseLevel: training[lang]!.level,
    OtpPurpose: Object.fromEntries(OTP.map((k, i) => [k, APP_ONLY[lang]![i]!])),
    LocalJobContactVia: { call: APP_ONLY[lang]!.at(-1)!, whatsapp: 'WhatsApp' },
  };
  for (const [dir, name, fields] of SOURCES) {
    const file = ['ts', 'tsx'].map((ext) => `${src}/${dir}/${lang}.${ext}`).find((f) => existsSync(f));
    const table = file && (await load(file))[name];
    if (!table) throw new Error(`No ${name} for ${lang} in ${dir}`);
    for (const [enumName, field] of Object.entries(fields)) {
      const labels = table[field];
      if (!labels || Object.values(labels).some((v) => typeof v !== 'string')) throw new Error(`${name}.${field} (${lang}) is not a table of labels`);
      enums[enumName] = labels as Record<string, string>;
    }
  }
  out.push(`  '${lang}': {`);
  for (const [enumName, labels] of Object.entries(enums)) {
    out.push(`    '${enumName}': {${Object.entries(labels).map(([k, v]) => `'${k}': ${dartString(v)}`).join(', ')}},`);
  }
  out.push('  },');
}
writeFileSync(
  'lib/core/config/enum_labels.g.dart',
  [
    '// GENERATED by tool/gen_enum_labels.mts from the website\'s word files. Do not edit.',
    '',
    '/// Enum labels by language, enum and value. English is not here: it comes from the API.',
    'const Map<String, Map<String, Map<String, String>>> enumLabels = {',
    ...out,
    '};',
    '',
  ].join('\n'),
);
console.log(`${LANGS.length} languages`);
