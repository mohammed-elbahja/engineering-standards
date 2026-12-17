package com.pprdsystems.example;

/** Provides integer arithmetic. */
public final class Calculator {
  private Calculator() {}

  /** Adds two integers. */
  public static int add(int left, int right) {
    return Math.addExact(left, right);
  }
}
