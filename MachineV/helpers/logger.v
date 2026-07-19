module helpers
import term

pub fn logger_api_info(msg string) {
	println(term.white('[') + term.yellow('API') + term.white(']') 
	+ term.white('[') + term.blue('INFO') + term.white(']') 
	+ ' --> ' + term.white(msg))
}

pub fn logger_api_error(msg string) {
	println(term.white('[') + term.yellow('API') + term.white(']') 
	+ term.white('[') + term.red('ERROR') + term.white(']') 
	+ ' --> ' + term.white(msg))
}

pub fn logger_api_fatal(msg string) {
	println(term.white('[') + term.yellow('API') + term.white(']') 
	+ term.white('[') + term.bright_red('FATAL ERROR') + term.white(']') 
	+ ' --> ' + term.white(msg))
	print_backtrace()
	exit(-1)
}

pub fn logger_system_info(msg string) {
	println(term.white('[') + term.gray('SYSTEM') + term.white(']') 
	+ term.white('[') + term.blue('INFO') + term.white(']') 
	+ ' --> ' + term.white(msg))
}

pub fn logger_system_error(msg string) {
	println(term.white('[') + term.gray('SYSTEM') + term.white(']') 
	+ term.white('[') + term.red('ERROR') + term.white(']') 
	+ ' --> ' + term.white(msg))
}

pub fn logger_system_fatal(msg string) {
	println(term.white('[') + term.gray('SYSTEM') + term.white(']') 
	+ term.white('[') + term.bright_red('FATAL ERROR') + term.white(']') 
	+ ' --> ' + term.white(msg))
	print_backtrace()
	exit(-1)
}