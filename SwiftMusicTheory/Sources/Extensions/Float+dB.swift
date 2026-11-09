import Foundation

public extension Float {

  var dBToPower: Self {
    pow(10, self / 10)
  }

  var dBToAmplitude: Self {
    pow(10, self / 20)
  }

  var dBFromPower: Self {
    self > 0 ? 10.0 * log10(self) : -.infinity
  }

  var dBFromAmplitude: Self {
    self > 0 ? 20.0 * log10(self) : -.infinity
  }
}
