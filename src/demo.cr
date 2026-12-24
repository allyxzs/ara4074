# Command-line demo for ARA 4074 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4074"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4074.summary(lang)
puts Ara4074.privacy_note(lang)
puts
puts "== Ideas =="
Ara4074::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4074.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4074.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4074.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4074::Task.new("venue", true), Ara4074::Task.new("cake")]
guests = [Ara4074::Guest.new("Ana", 1, true), Ara4074::Guest.new("Bob", 1)]
moments = [Ara4074::Moment.new("19:00", "arrival"), Ara4074::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4074.tasks_done(tasks)}/#{tasks.size} (#{Ara4074.progress(Ara4074.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4074.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4074.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4074.budget_share(195.5, guests.size)}"
puts Ara4074.retrospective(moments, lang)
puts Ara4074.welcome("Allyson", lang)
