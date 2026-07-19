module helpers

pub struct TickBidInfo {
	price string
	volume string
}

pub struct TickData {
	code 		string
	seq 		i64
	tick_time 	i64
	bids		[]TickBidInfo
	asks		[]TickBidInfo
}

pub fn handle_tick(shared engine Engine, sock_resp &SocketData) {
	lock engine {
		if sock_resp.data.asks.len == 0 || sock_resp.data.bids.len == 0 {
			logger_api_error("tick ignoré: bid ou ask vide")
			engine.bad_api_resp_count +=1
			return
		}
	}

	asks_price := sock_resp.data.asks[0].price.f64()
	bids_price := sock_resp.data.bids[0].price.f64()
	tick_price := (asks_price + bids_price) / 2

	logger_system_info("current tick price : " + tick_price.str())

	lock engine {
		engine.bad_api_resp_count = 0
	}
}