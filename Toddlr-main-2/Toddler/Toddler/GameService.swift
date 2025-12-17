import Foundation

enum NetworkError: Error {
    case invalidURL
    case noData
}

final class GameService {

    private let urlString = "https://www.htmlgames.com/rss/games.php?json="

    func fetchGames(completion: @escaping (Result<[Game], Error>) -> Void) {

        guard let url = URL(string: urlString) else {
            completion(.failure(NetworkError.invalidURL))
            return
        }

        print("fetchGames called")

        URLSession.shared.dataTask(with: url) { data, _, error in

            if let error = error {
                print("network error:", error)
                completion(.failure(error))
                return
            }

            guard let data = data else {
                print("no data")
                completion(.failure(NetworkError.noData))
                return
            }

            print("data size:", data.count)

            do {
                let games = try JSONDecoder().decode([Game].self, from: data)
                print("decoded games:", games.count)
                completion(.success(games))
            } catch {
                print("decode error:", error)
                completion(.failure(error))
            }

        }.resume()
    }


}

