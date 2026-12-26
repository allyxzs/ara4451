# Command-line demo for ARA 4451 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4451"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4451.summary(lang)
puts Ara4451.privacy_note(lang)
puts
puts "== Ideas =="
Ara4451::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4451.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4451.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4451.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4451::Task.new("venue", true), Ara4451::Task.new("cake")]
guests = [Ara4451::Guest.new("Ana", 1, true), Ara4451::Guest.new("Bob", 1)]
moments = [Ara4451::Moment.new("19:00", "arrival"), Ara4451::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4451.tasks_done(tasks)}/#{tasks.size} (#{Ara4451.progress(Ara4451.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4451.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4451.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4451.budget_share(195.5, guests.size)}"
puts Ara4451.retrospective(moments, lang)
puts Ara4451.welcome("Allyson", lang)
