# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#
# db/seeds.rb

Movie.destroy_all

movies = [
  {
    title: "Wonder Woman 1984",
    overview: "Wonder Woman comes into conflict with the Soviet Union during the Cold War in the 1980s.",
    poster_url: "https://image.tmdb.org/t/p/original/8UlWHLMpgZm9bx6QYh0NFoq67TZ.jpg",
    rating: 6.9
  },
  {
    title: "The Shawshank Redemption",
    overview: "Framed in the 1940s for double murder, upstanding banker Andy Dufresne begins a new life at the Shawshank prison.",
    poster_url: "https://image.tmdb.org/t/p/original/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg",
    rating: 8.7
  },
  {
    title: "Titanic",
    overview: "101-year-old Rose DeWitt Bukater tells the story of her life aboard the Titanic.",
    poster_url: "https://image.tmdb.org/t/p/original/9xjZS2rlVxm8SFx8kPC3aIGCOYQ.jpg",
    rating: 7.9
  },
  {
    title: "Ocean's Eight",
    overview: "Debbie Ocean, a criminal mastermind, gathers a crew of female thieves to pull off the heist of the century.",
    poster_url: "https://image.tmdb.org/t/p/original/MvYpKlpFukTivnlBhizGbkAe3v.jpg",
    rating: 7.0
  },
  {
    title: "The Godfather",
    overview: "The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son.",
    poster_url: "https://image.tmdb.org/t/p/original/3bhkrj58Vtu7enYsRolD1fZdja1.jpg",
    rating: 9.2
  },
  {
    title: "The Dark Knight",
    overview: "Batman faces a criminal mastermind who plunges Gotham City into chaos.",
    poster_url: "https://image.tmdb.org/t/p/original/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
    rating: 9.0
  },
  {
    title: "Inception",
    overview: "A skilled thief who steals corporate secrets through dream-sharing technology is given the task of planting an idea into the mind of a CEO.",
    poster_url: "https://image.tmdb.org/t/p/original/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg",
    rating: 8.8
  },
  {
    title: "Interstellar",
    overview: "A team of explorers travels through a wormhole in space in an attempt to ensure humanity's survival.",
    poster_url: "https://image.tmdb.org/t/p/original/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg",
    rating: 8.7
  },
  {
    title: "The Matrix",
    overview: "A computer hacker discovers that reality as he knows it is actually a simulated world.",
    poster_url: "https://image.tmdb.org/t/p/original/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg",
    rating: 8.7
  },
  {
    title: "Pulp Fiction",
    overview: "The lives of two mob hitmen, a boxer, a gangster and his wife intertwine in a series of unexpected stories.",
    poster_url: "https://image.tmdb.org/t/p/original/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg",
    rating: 8.8
  },
  {
    title: "Forrest Gump",
    overview: "The story of a kind-hearted man whose life intersects with several major moments in American history.",
    poster_url: "https://image.tmdb.org/t/p/original/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg",
    rating: 8.8
  },
  {
    title: "Fight Club",
    overview: "An insomniac office worker and a mysterious soap maker form an underground fight club.",
    poster_url: "https://image.tmdb.org/t/p/original/bptfVGEQuv6vDTIMVCHjJ9Dz8PX.jpg",
    rating: 8.8
  },
  {
    title: "Parasite",
    overview: "A struggling family becomes increasingly involved with a wealthy household, leading to unexpected consequences.",
    poster_url: "https://image.tmdb.org/t/p/original/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg",
    rating: 8.5
  },
  {
    title: "The Lord of the Rings: The Fellowship of the Ring",
    overview: "A young hobbit begins a dangerous journey to destroy a powerful ring before it falls into the hands of its creator.",
    poster_url: "https://image.tmdb.org/t/p/original/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg",
    rating: 8.9
  },
  {
    title: "Gladiator",
    overview: "A former Roman general seeks revenge after being betrayed and forced into slavery.",
    poster_url: "https://image.tmdb.org/t/p/original/ty8TGRuvJLPUmAR1H1nRIsgwvim.jpg",
    rating: 8.5
  },
  {
    title: "The Prestige",
    overview: "Two rival magicians become obsessed with defeating each other through increasingly dangerous illusions.",
    poster_url: "https://image.tmdb.org/t/p/original/5MXyQfz8xUP3dIFPTubhTsbFY6N.jpg",
    rating: 8.5
  },
  {
    title: "Django Unchained",
    overview: "A freed slave joins a bounty hunter and sets out to rescue his wife from a brutal plantation owner.",
    poster_url: "https://image.tmdb.org/t/p/original/7oWY8VDWW7thTzWh3OKYRkWUlD5.jpg",
    rating: 8.5
  },
  {
    title: "Whiplash",
    overview: "A young drummer enrolls in a demanding music conservatory where his teacher pushes him to his limits.",
    poster_url: "https://image.tmdb.org/t/p/original/7fn624j5lj3xTme2SgiLCeNOVIE.jpg",
    rating: 8.5
  },
  {
    title: "The Truman Show",
    overview: "A man gradually discovers that his entire life is actually the subject of a reality television show.",
    poster_url: "https://image.tmdb.org/t/p/original/aCHn2TXYJfzPXQKA6r9mKPbMlUB.jpg",
    rating: 8.3
  },
  {
    title: "City of God",
    overview: "Two boys growing up in a violent neighborhood of Rio de Janeiro take very different paths through life.",
    poster_url: "https://image.tmdb.org/t/p/original/k7sE3loFwuU2mqf7FbZBeE3r3G.jpg",
    rating: 8.6
  }
]

movies.each do |movie|
  Movie.find_or_create_by!(title: movie[:title]) do |new_movie|
    new_movie.overview = movie[:overview]
    new_movie.poster_url = movie[:poster_url]
    new_movie.rating = movie[:rating]
  end
end

puts "Created #{Movie.count} movies"
