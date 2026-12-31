package org.example;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class CalculatorTest {
    private static final double DELTA = 0.0001;

    @Test
    void testAdd() {
        assertEquals(8, Calculator.add(5, 3));
    }

    @Test
    void testSubtract() {
        assertEquals(2.0, Calculator.subtract(5.0, 3.0), DELTA);
    }

    @Test
    void testMultiply() {
        assertEquals(15.0, Calculator.multiply(5.0, 3.0), DELTA);
    }

    @Test
    void testDivide() {
        assertEquals(2.5, Calculator.divide(5.0, 2.0), DELTA);
    }

    @Test
    void testDivideByZero() {
        assertThrows(ArithmeticException.class, () -> Calculator.divide(5.0, 0.0));
    }
}