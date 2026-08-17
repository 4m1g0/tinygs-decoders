meta:
  id: sanskarsat_1
  title: SanskarSat-1 Telemetry Frame
  application: SanskarSat-1
  endian: le

doc: |
  Telemetry beacon frame for SanskarSat-1.
  Reverse-engineered from a single captured packet by matching decoded
  values back to their byte offsets. Fields marked "unconfirmed" were
  all-zero in the sample packet and should be validated against more
  captures before being treated as final (especially the reserved bytes
  and the torquer/low-battery byte block).

  Frame length: 101 bytes.

seq:
  - id: sync_byte
    type: u1
    doc: Fixed frame marker, observed as 0xFF.

  - id: packet_type
    type: u1
    doc: Observed as 0x01. Possibly packet/subsystem ID. Unconfirmed.

  - id: reserved_0
    size: 2
    doc: Always 0x0000 in the sample. Purpose unconfirmed.

  - id: accel_x
    type: f4
    doc: Accelerometer X axis, m/s^2.
  - id: accel_y
    type: f4
    doc: Accelerometer Y axis, m/s^2.
  - id: accel_z
    type: f4
    doc: Accelerometer Z axis, m/s^2.

  - id: gyro_x
    type: f4
    doc: Gyroscope X axis, deg/s.
  - id: gyro_y
    type: f4
    doc: Gyroscope Y axis, deg/s.
  - id: gyro_z
    type: f4
    doc: Gyroscope Z axis, deg/s.

  - id: mag_x
    type: f4
    doc: Magnetometer X axis, microtesla.
  - id: mag_y
    type: f4
    doc: Magnetometer Y axis, microtesla.
  - id: mag_z
    type: f4
    doc: Magnetometer Z axis, microtesla.

  - id: temperature_c
    type: f4
    doc: Onboard temperature, degrees Celsius.

  - id: vbatt
    type: f4
    doc: Battery voltage, volts.

  - id: low_battery_flag
    type: u1
    enum: bool_flag
    doc: 0 = NO / not low. Unconfirmed against a nonzero sample.

  - id: torquer_x_status
    type: u1
    enum: torquer_state
    doc: Magnetic torquer X state. 0 = Coast. Other values unconfirmed.
  - id: torquer_y_status
    type: u1
    enum: torquer_state
    doc: Magnetic torquer Y state. 0 = Coast. Other values unconfirmed.
  - id: torquer_z_status
    type: u1
    enum: torquer_state
    doc: Magnetic torquer Z state. 0 = Coast. Other values unconfirmed.

  - id: sun_xminus
    type: f4
    doc: Sun sensor -X face, lux. (Corrected label; was mislabeled sun_xplus.)
  - id: sun_yminus
    type: f4
    doc: Sun sensor -Y face, lux.
  - id: sun_zminus
    type: f4
    doc: Sun sensor -Z face, lux.
  - id: sun_xplus
    type: f4
    doc: Sun sensor +X face, lux. (Corrected label; was mislabeled sun_xminus.)
  - id: sun_yplus
    type: f4
    doc: Sun sensor +Y face, lux.
  - id: sun_zplus
    type: f4
    doc: Sun sensor +Z face, lux.

  - id: epoch_seconds
    type: u4
    doc: Epoch time counter, seconds.

  - id: telemetry_counter
    type: u4
    doc: Incrementing telemetry frame counter.

  - id: sys_voltage
    type: f4
    doc: System bus voltage, volts.
  - id: sys_current
    type: f4
    doc: System bus current, mA (negative = discharge/draw).
  - id: charge_current
    type: f4
    doc: Charge current, mA.
  - id: power_draw
    type: f4
    doc: Power draw, W (negative = net consumption).

  - id: solar_active
    type: u1
    enum: bool_flag
    doc: 0 = NO, solar panels not actively charging.

enums:
  bool_flag:
    0: false_val
    1: true_val

  torquer_state:
    0: coast
    1: charge
    2: discharge
