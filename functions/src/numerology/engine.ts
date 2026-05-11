export type NumerologyInput = {
  fullName: string;
  dateOfBirth: string;
  mobileNumber: string;
  gender?: 'male' | 'female' | string;
  partnerDateOfBirth?: string;
  locale?: string;
};

export type NumerologyProfile = ReturnType<typeof calculateNumerology>;

const pythagorean: Record<string, number> = {
  A: 1, J: 1, S: 1, B: 2, K: 2, T: 2, C: 3, L: 3, U: 3,
  D: 4, M: 4, V: 4, E: 5, N: 5, W: 5, F: 6, O: 6, X: 6,
  G: 7, P: 7, Y: 7, H: 8, Q: 8, Z: 8, I: 9, R: 9,
};
const vowels = new Set(['A', 'E', 'I', 'O', 'U']);
const planets: Record<number, string> = {1: 'Sun', 2: 'Moon', 3: 'Jupiter', 4: 'Rahu/Uranus', 5: 'Mercury', 6: 'Venus', 7: 'Ketu/Neptune', 8: 'Saturn', 9: 'Mars'};
const colors: Record<number, string> = {1: 'Gold', 2: 'Pearl White', 3: 'Yellow', 4: 'Electric Blue', 5: 'Green', 6: 'Pink', 7: 'Violet', 8: 'Navy Blue', 9: 'Red'};

export function calculateNumerology(input: NumerologyInput, now = new Date()) {
  const dob = parseDob(input.dateOfBirth);
  const lifePath = reduceDigits(`${dob.getUTCDate()}${dob.getUTCMonth() + 1}${dob.getUTCFullYear()}`);
  const destiny = nameNumber(input.fullName, true, true);
  const soulUrge = nameNumber(input.fullName, true, false);
  const personality = nameNumber(input.fullName, false, true);
  const driver = reduceNumber(dob.getUTCDate());
  const mobileDigits = digits(input.mobileNumber);
  const mobileTotal = mobileDigits.reduce((a, b) => a + b, 0);
  const grid = loShu(dob);
  const missingNumbers = Object.entries(grid).filter(([, count]) => count === 0).map(([n]) => Number(n));
  const repeatedNumbers = Object.fromEntries(Object.entries(grid).filter(([, count]) => count > 1));
  const partnerLifePath = input.partnerDateOfBirth ? reduceDigits(compactDate(parseDob(input.partnerDateOfBirth))) : undefined;

  return {
    lifePath,
    destiny,
    soulUrge,
    personality,
    maturity: reduceNumber(lifePath + destiny),
    personalYear: reduceNumber(dob.getUTCDate() + dob.getUTCMonth() + 1 + now.getUTCFullYear()),
    driver,
    conductor: lifePath,
    kua: kuaNumber(dob.getUTCFullYear(), input.gender),
    mobileTotal,
    mobileRoot: reduceNumber(mobileTotal),
    loShuGrid: grid,
    missingNumbers,
    repeatedNumbers,
    planetaryInfluences: planets,
    luckyNumbers: [...new Set([lifePath, destiny, driver])].sort((a, b) => a - b),
    luckyColors: [...new Set([colors[lifePath], colors[destiny], colors[driver]])],
    luckyDates: luckyDates(now, new Set([lifePath, destiny, driver])),
    compatibilityScore: partnerLifePath ? compatibilityScore(lifePath, partnerLifePath) : null,
  };
}

export function reduceNumber(value: number): number {
  const master = new Set([11, 22, 33]);
  let n = Math.abs(value);
  while (n > 9 && !master.has(n)) n = digits(String(n)).reduce((a, b) => a + b, 0);
  return n;
}
export function reduceDigits(value: string): number { return reduceNumber(digits(value).reduce((a, b) => a + b, 0)); }
export function kuaNumber(year: number, gender?: string): number {
  const root = reduceDigits(String(year));
  const female = gender?.toLowerCase() === 'female';
  let kua = female ? reduceNumber(root + 4) : reduceNumber(11 - root);
  if (kua === 5) kua = female ? 8 : 2;
  return kua;
}
export function compatibilityScore(a: number, b: number): number {
  const pair = [a, b].sort((x, y) => x - y).join('-');
  if (a === b) return 92;
  if (new Set(['1-3', '1-5', '2-6', '3-9', '4-8', '5-7', '6-9']).has(pair)) return 86;
  return Math.max(35, Math.min(78, 78 - Math.abs(a - b) * 6));
}
function digits(value: string): number[] { return [...value].filter((c) => /\d/.test(c) && c !== '0').map(Number); }
function nameNumber(name: string, includeVowels: boolean, includeConsonants: boolean): number {
  const sum = [...name.toUpperCase().replace(/[^A-Z]/g, '')].reduce((total, char) => {
    const isVowel = vowels.has(char);
    return (isVowel && includeVowels) || (!isVowel && includeConsonants) ? total + (pythagorean[char] ?? 0) : total;
  }, 0);
  return reduceNumber(sum);
}
function parseDob(value: string): Date {
  const dob = new Date(`${value}T00:00:00.000Z`);
  if (Number.isNaN(dob.getTime())) throw new Error('Invalid ISO dateOfBirth. Expected YYYY-MM-DD.');
  return dob;
}
function compactDate(dob: Date): string { return `${dob.getUTCDate()}${dob.getUTCMonth() + 1}${dob.getUTCFullYear()}`; }
function loShu(dob: Date): Record<number, number> {
  const counts: Record<number, number> = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0, 7: 0, 8: 0, 9: 0};
  for (const digit of digits(`${String(dob.getUTCDate()).padStart(2, '0')}${String(dob.getUTCMonth() + 1).padStart(2, '0')}${dob.getUTCFullYear()}`)) counts[digit] += 1;
  return counts;
}
function luckyDates(now: Date, roots: Set<number>): number[] {
  const days = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth() + 1, 0)).getUTCDate();
  return Array.from({length: days}, (_, i) => i + 1).filter((day) => roots.has(reduceNumber(day)));
}
