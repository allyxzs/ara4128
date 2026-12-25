# Command-line demo for ARA 4128 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4128"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4128.summary(lang)
puts Ara4128.privacy_note(lang)
puts
puts "== Ideas =="
Ara4128::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4128.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4128.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4128.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4128::Task.new("venue", true), Ara4128::Task.new("cake")]
guests = [Ara4128::Guest.new("Ana", 1, true), Ara4128::Guest.new("Bob", 1)]
moments = [Ara4128::Moment.new("19:00", "arrival"), Ara4128::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4128.tasks_done(tasks)}/#{tasks.size} (#{Ara4128.progress(Ara4128.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4128.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4128.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4128.budget_share(195.5, guests.size)}"
puts Ara4128.retrospective(moments, lang)
puts Ara4128.welcome("Allyson", lang)
