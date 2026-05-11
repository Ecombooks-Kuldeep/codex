const assert = require('node:assert/strict');
const test = require('node:test');
const {calculateNumerology, reduceNumber, kuaNumber, compatibilityScore} = require('../src/numerology/engine.core.cjs');

test('reduces numerology numbers with master numbers preserved', () => {
  assert.equal(reduceNumber(29), 11);
  assert.equal(reduceNumber(38), 11);
  assert.equal(reduceNumber(40), 4);
});

test('calculates core numerology profile accurately', () => {
  const profile = calculateNumerology({fullName: 'Aarav Sharma', dateOfBirth: '1992-07-14', mobileNumber: '9876543210', gender: 'male'}, new Date('2026-05-11T00:00:00Z'));
  assert.equal(profile.lifePath, 33);
  assert.equal(profile.driver, 5);
  assert.equal(profile.conductor, 33);
  assert.equal(profile.personalYear, 4);
  assert.equal(profile.mobileTotal, 45);
  assert.equal(profile.mobileRoot, 9);
  assert.equal(profile.loShuGrid[1], 2);
  assert.deepEqual(profile.missingNumbers, [3,5,6,8]);
});

test('calculates kua and compatibility', () => {
  assert.equal(kuaNumber(1992, 'male'), 8);
  assert.equal(kuaNumber(1992, 'female'), 7);
  assert.equal(compatibilityScore(1, 3), 86);
});
