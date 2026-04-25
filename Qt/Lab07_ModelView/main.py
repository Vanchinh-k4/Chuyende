import sys
import select
import time

p = select.poll()
p.register(sys.stdin, select.POLLIN)

while True:
    if p.poll(0):
        data = sys.stdin.readline()
        print("ESP32 Echo: " + data, end="")
    time.sleep(0.1)