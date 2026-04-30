package playground_onsi

import onsi "../"
import "core:fmt"
import "core:os"

main :: proc() {
	onsi.clear()
	for {
		buf: [256]byte
		fmt.println("Please enter some text:")
		str, err := prompt(buf[:])
		onsi.clear()

		if err != nil {
			fmt.eprintln("Error reading: ", err)
			return
		}

		if str == "exit\n" {
			fmt.println("Exiting...")
			return
		}
		fmt.println("Outputted text:", str)
	}
}

prompt :: proc(buffer: []byte) -> (string, os.Error) {
	n, err := os.read(os.stdin, buffer)
	if err != nil {
		fmt.eprintln("Error reading: ", err)
		return "", err
	}

	return string(buffer[:n]), nil
}
