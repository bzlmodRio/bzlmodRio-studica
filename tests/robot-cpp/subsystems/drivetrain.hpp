#pragma once

#include <wpi/commands2/SubsystemBase.hpp>
#include <wpi/drive/DifferentialDrive.hpp>
#include <wpi/drivers/motor/PWMVictorSPX.hpp>
#include <wpi/hal/SimDevice.hpp>
#include <wpi/hardware/rotation/Encoder.hpp>
#include <wpi/math/kinematics/DifferentialDriveOdometry.hpp>
#include <wpi/simulation/DifferentialDrivetrainSim.hpp>
#include <wpi/simulation/EncoderSim.hpp>
#include <wpi/simulation/SimDeviceSim.hpp>
#include <wpi/smartdashboard/Field2d.hpp>

#include "studica/Navx.hpp"

#include "robot-cpp/subsystems/ports.hpp"

class DriveTrain : public wpi::cmd::SubsystemBase {
 public:
  DriveTrain();

  void ArcadeDrive(double throttle, double rotation);

  double GetHeading();

  void Reset();

  double GetAverageDistance();

  void UpdateOdometry();

  void Periodic() override;

  void SimulationPeriodic() override;

 private:
  void Log();

  wpi::PWMVictorSPX m_leftMotorA{kDrivetrainMotorLeftAPort};
  wpi::PWMVictorSPX m_leftMotorB{kDrivetrainMotorLeftBPort};

  wpi::PWMVictorSPX m_rightMotorA{kDrivetrainMotorRightAPort};
  wpi::PWMVictorSPX m_rightMotorB{kDrivetrainMotorRightBPort};

  wpi::DifferentialDrive m_robotDrive{m_leftMotorA, m_rightMotorA};

  wpi::Encoder m_leftEncoder{kDrivetrainEncoderLeftPortA,
                             kDrivetrainEncoderLeftPortB};
  wpi::Encoder m_rightEncoder{kDrivetrainEncoderRightPortA,
                              kDrivetrainEncoderRightPortB};
  studica::Navx m_gyro{kNavxCanId};

  wpi::math::DifferentialDriveOdometry m_odometry{
      m_gyro.GetRotation2d().value_or(wpi::math::Rotation2d{}), 0_m, 0_m};
  wpi::Field2d m_field;

  // Simulation
  wpi::hal::SimDouble m_gyroSim;
  wpi::sim::EncoderSim m_leftEncoderSim{m_leftEncoder};
  wpi::sim::EncoderSim m_rightEncoderSim{m_rightEncoder};
  wpi::sim::DifferentialDrivetrainSim m_drivetrainSimulator;
};
