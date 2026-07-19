module helpers

pub struct Engine {
	pub mut:
		engine_running		bool
		first_api_response 	bool
		bad_api_resp_count 	int
}