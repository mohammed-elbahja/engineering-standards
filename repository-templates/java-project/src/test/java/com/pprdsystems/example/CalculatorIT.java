package com.pprdsystems.example;

import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

/** Integration lifecycle smoke test. */
class CalculatorIT {
  @Test
  void verifiesArithmetic() {
    assertEquals(0, Calculator.add(-1, 1));
  }
}
