10.times do
  Challenge.create(
    title: Faker::Game.title,
    description: Faker::Game.genre,
    start_date: Faker::Date.between(from: '2020-09-23', to: '2025-09-25'),
    end_date: Faker::Date.between(from: '2021-09-23', to: '2028-09-25')
  )
end