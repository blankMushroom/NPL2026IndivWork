print "Enter a line of text: "
text = STDIN.gets
text ||= ""

output_path = ARGV[0] || "output.txt"
File.write(output_path, text, mode: "w", encoding: "UTF-8")
puts "Text has been written to #{File.expand_path(output_path)}"
