class HumidityDataSource {
  double _mockHumidity = 35;

  double fetchHumidity() {
    // Simulation réaliste
    _mockHumidity += 5;
    if (_mockHumidity > 70) _mockHumidity = 30;
    return _mockHumidity;
  }
}
