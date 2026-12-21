package studicalibjava;

import com.studica.frc.Navx;

public final class Main {
  private Main() {}

  public static void main(String[] args) {
    try (Navx imu = new Navx(0)) {
      System.out.println(imu.isConnected());
    }
  }
}
