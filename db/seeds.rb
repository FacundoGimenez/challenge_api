Dir[Rails.root.join('db/seeds/*.rb')].sort.each do |file|
  puts "seeds #{file} ..."
  load file
end
