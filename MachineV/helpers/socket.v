module helpers

import net.websocket as socket
import json
import time

enum API_REQUEST_CMD_ID {
	heartbeat = 22000
	subscription = 22002

}

enum API_RESPONSE_CMD_ID {
	heartbeat = 22001
	subscription = 22003
}

struct SocketMsg {
	cmd_id 	int
	seq_id 	int
	trace 	string
	ret 	int
	msg 	string
}
struct SocketData {
	cmd_id 	int
	data 	helpers.TickData
}

pub fn ws_keepalive(shared engine Engine, mut c socket.Client)! {
	for engine.engine_running {
		logger_api_info("sending heartbeat to ALLTICK API")
		c.write_string('
			{
				"cmd_id": 22000,
				"seq_id": 123,
				"trace": "3baaa938-f92c-4a74-a228-fd49d5e2f8bc-1678419657806",
				"data": {}
			}
		')!

		time.sleep(10* time.second)
	}
}

pub fn ws_connect() &socket.Client {
	// https://apis.alltick.co/en/websocket/introduction
	mut client := socket.new_client("wss://quote.alltick.co/quote-b-ws-api?token=9bec49e27b5caa9a2afe9c920d68cf4c-c-app") or { panic(err) }

	client.on_close(fn (mut c socket.Client, code int, reason string) ! {
		println('[ALLTICK API] --> Connection closed. Code: ${code}, Reason: ${reason}')
	})

	client.on_error(fn (mut c socket.Client, err string) ! {
		println('[ALLTICK API] --> Error: ${err}')
	})

	client.on_open(fn (mut cli socket.Client)! {
		cli.write_string(
			'{
					"cmd_id": 22002,
					"seq_id": 123,
					"trace": "3baaa938-f92c-4a74-a228-fd49d5e2f8bc-1678419657806",
					"data": {
						"symbol_list": [
							{"code": "GOLD", "depth_level": 1}
						]
					}
				}'
		)!
	})

	client.connect() or {  }

	return client
}

pub fn handle_msg(shared engine Engine, mut cli socket.Client, msg &socket.Message)! {
	socket_response:= msg.payload.bytestr()
	is_msg_a_response := socket_response.contains('"seq_id":123')
	if is_msg_a_response {
		// The response from the API is a request response, not tick data
		decoded := json.decode(SocketMsg, socket_response)!
		
		if decoded.ret != 200 || decoded.msg != "ok" {
			logger_api_fatal("Bad response from API")
		}

		code := unsafe { API_RESPONSE_CMD_ID(decoded.cmd_id) }
		match code {
			.heartbeat { logger_api_info("heartbeat response received") }
			.subscription { logger_api_info("socket subscription succeded") }
		}
	}
	else {
		decoded := json.decode(SocketData, socket_response)!
		helpers.handle_tick(shared engine, decoded)
	}
}