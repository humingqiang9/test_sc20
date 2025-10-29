const { expect } = require('chai');
const { addNumbers, subtractNumbers } = require('./utils');

describe('Utility Functions Test Suite', function() {
  describe('addNumbers function', function() {
    it('should add two positive numbers correctly', function() {
      const result = addNumbers(2, 3);
      expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', function() {
      const result = addNumbers(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', function() {
      const result = addNumbers(5, -3);
      expect(result).to.equal(2);
    });

    it('should throw an error when first argument is not a number', function() {
      expect(() => addNumbers('2', 3)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
      expect(() => addNumbers(2, '3')).to.throw('Both arguments must be numbers');
    });
  });

  describe('subtractNumbers function', function() {
    it('should subtract two positive numbers correctly', function() {
      const result = subtractNumbers(5, 3);
      expect(result).to.equal(2);
    });

    it('should subtract a larger number from a smaller one correctly', function() {
      const result = subtractNumbers(3, 5);
      expect(result).to.equal(-2);
    });

    it('should throw an error when first argument is not a number', function() {
      expect(() => subtractNumbers('5', 3)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
      expect(() => subtractNumbers(5, '3')).to.throw('Both arguments must be numbers');
    });
  });
});