#include "Arduino.h"
#include "PinDefinitionsAndMore.h"
#include <IRremote.hpp>

char logbuf[256];

void setup()
{
  Serial.begin(9600);
  while (!Serial);

  IrSender.begin();
}

void loop() {
  if (Serial.available() > 0) {
    auto const c = Serial.read();

    snprintf(logbuf, sizeof(logbuf), "Read %d", c);
    Serial.println(logbuf);
    Serial.flush();

    IrSender.sendNEC(0x40, c, 0);
  }
}
