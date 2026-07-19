import helpers

import net.websocket as socket
import time

fn main() {
	shared engine := helpers.Engine{
		engine_running:		true,
		bad_api_resp_count: 0
		}
	running := true

	//client := helpers.ws_connect()
	mut client := helpers.ws_connect()

	client.on_message(fn [shared engine](mut cli socket.Client, msg &socket.Message)! {
		helpers.handle_msg(shared engine, mut cli, msg)!
	})

	spawn client.listen() // no `!` here — spawn on its own thread
	spawn helpers.ws_keepalive(shared engine, mut client)
	// main thread continues here, free to do other work
	for running {
		// your actual polling/detection logic, or just sleep
		time.sleep(100 * time.millisecond)
	}


	client.close(0, "exit")!
	client.free()
}