# Arduino / Qt remote for Toshiba 32EL833F (CT-90326)

I lost my TV remote and accidently activated the "Panel Lock" option, meaning the TV remote became **mandatory** to do anything: turn on/off, change source, volume, etc... As the manual states

> Panel Lock disables the buttons on the television. All buttons on the remote control can still be used.
>
> When Panel Lock is On, a reminder will appear when the buttons on the television are pressed. If the standby button is pressed the television will switch off and can only be brought out of standby by using the remote control.

This quick project aimed at making my TV usable again. There are 2 sides:
- An Arduino hooked up to an IR LED, waiting for IR commands on the serial port.
- A Qt application mapping all the buttons from the CT-90326 remote and sending the corresponding IR commands to the serial port.

## How to build & run

### Build the Arduino side

The Arduino side uses PlatformIO.
```bash
cd arduino-remote
pio run --target upload
```

You may need to edit:
- `platformio.ini` in case you're not using the same board as me.
  - In which case you may also need to adjust which pin to hook up the IR LED to. 
- the address, i.e the 1st argument to `sendNEC()` in which I've hardcoded `0x40` (which is fit for my Toshiba TV).
  - or even the protocol used in case you need something else than NEC. 



### Build the Qt side

The Qt side obviously uses Qt6 Quick and SerialPort.

```bash
cd qt-remote
mkdir build
cmake -B build
cmake --build build
```

You may need to change the serial device it connects to: `/dev/ttyACM0` is hardcoded.

### Run

- Wire the IR LED to your Arduino.
  - I did it the simplest way possible: with only the LED and a 220ohms resistor.
  - The resistor might not even be needed: I don't know, I've read conflicting information and I'm only a software guy.
- Wire the Arduino board to your computer via USB.
- Place everything so the IR LED is in range of your TV's IR receiver.
- Launch the Qt app.
- Click the buttons :-)

![CT-90326](./app.png)

## References

- [Arduino-IRremote](https://github.com/Arduino-IRremote/Arduino-IRremote)
- [irdb](https://github.com/probonopd/irdb) / [CT-90326](https://github.com/probonopd/irdb/blob/master/codes/Toshiba/Unknown_CT-90326/64%2C-1.csv)
