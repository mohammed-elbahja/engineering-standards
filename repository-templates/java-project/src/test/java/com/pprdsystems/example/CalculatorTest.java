package com.pprdsystems.example;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

/** Verifies integer arithmetic. */
class CalculatorTest {
  @Test
  void addsIntegers() {
    assertEquals(5, Calculator.add(2, 3));
  }
}
