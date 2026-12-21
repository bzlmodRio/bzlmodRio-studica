package studicalibjava;

import com.studica.frc.Navx;
import org.junit.jupiter.api.Test;

class BasicTest {
  @Test
  void basicTest() {
    try (Navx imu = new Navx(0)) {
      System.out.println(imu.isConnected());
    }
  }
}
