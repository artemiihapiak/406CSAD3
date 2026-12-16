const { add } = require('../src/calc');

test('BasicAddition', () => {
  expect(add(2, 3)).toBe(5);
});
