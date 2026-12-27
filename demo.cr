# Command-line demo for ARA 5519 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5519"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5519.summary(lang)
puts Ara5519.privacy_note(lang)
puts
puts "== Ideas =="
Ara5519::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5519.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5519.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5519.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5519::Task.new("venue", true), Ara5519::Task.new("cake")]
guests = [Ara5519::Guest.new("Ana", 1, true), Ara5519::Guest.new("Bob", 1)]
moments = [Ara5519::Moment.new("19:00", "arrival"), Ara5519::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5519.tasks_done(tasks)}/#{tasks.size} (#{Ara5519.progress(Ara5519.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5519.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5519.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5519.budget_share(195.5, guests.size)}"
puts Ara5519.retrospective(moments, lang)
puts Ara5519.welcome("Allyson", lang)
