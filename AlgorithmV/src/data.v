module src

import encoding.csv
import os

struct DataStructure {
	timestamp 	string
	open 		f64
	high 		f64
	low 		f64
	close 		f64
	volume 		i64
}

fn (d DataStructure) to_bytes() []u8 {
	mut data_map := map[int][]u8{}

	data_map[0] = d.timestamp.bytes()
	data_map[1] = d.open.str().bytes()
	data_map[2] = d.high.str().bytes()
	data_map[3] = d.low.str().bytes()
	data_map[4] = d.close.str().bytes()
	data_map[5] = d.timestamp.bytes()

	mut bbytes :=  []u8{}
	
	bbytes.insert(bbytes.len, d.timestamp.bytes())
	bbytes.insert(bbytes.len, d.open.str().bytes())
	bbytes.insert(bbytes.len, d.open.str().bytes())
	bbytes.insert(bbytes.len, d.open.str().bytes())
	bbytes.insert(bbytes.len, d.open.str().bytes())
	bbytes.insert(bbytes.len, d.volume.str().bytes())

	return bbytes
}

fn csv_to_binary(csv_data &[]string) []u8 {

	data := DataStructure{
		timestamp: csv_data[0]
		open : csv_data[1].f64()
		high : csv_data[2].f64()
		low : csv_data[3].f64()
		close : csv_data[4].f64()
		volume : csv_data[5].i64()
	}

	return data.to_bytes()
}

pub fn read_csv_data()! {
	file_data := os.read_file("data/XAUUSD_M1.csv") or { panic("Failed to read data file") }
	mut csv_reader := csv.new_reader(file_data)

	mut binary_data := []u8{}
	mut file := os.open_append("./compressed_data.txt") or { panic("ftocdf") }
	
	for {
		row := csv_reader.read() or { break }
		t_data := csv_to_binary(&row)

		//binary_data.insert(binary_data.len, t_data)
		file.write(t_data)!
	}

	file.close()
	//os.write_bytes("./compressed_data.txt", binary_data) or { panic("Failed to write compressed_data to file") }
}

pub fn read_data()! {

	data_file_path := "./compressed_data.txt" 
	mut data_file_content := ""

	if !os.exists(data_file_path) {
		pthread := spawn read_csv_data()
		println("Loading CSV Data")
		//content := pthread.wait()!
	}
}