import UIKit

final class GamesListViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!

    private var games: [Game] = []
    private let service = GameService()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        loadGames()
    }

    // MARK: - Data
    private func loadGames() {
        service.fetchGames { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let games):
                    self?.games = Array(games.prefix(20))
                    self?.tableView.reloadData()
                case .failure:
                    self?.showError()
                }
            }
        }
    }

    private func showError() {
        let alert = UIAlertController(
            title: "Ошибка",
            message: "Не удалось загрузить игры",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // MARK: - TableView
    private func setupTableView() {
        let nib = UINib(nibName: "GameCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "GameCell")
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 80
    }
}

// MARK: - UITableViewDataSource
extension GamesListViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        games.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "GameCell",
            for: indexPath
        ) as? GameCell else {
            return UITableViewCell()
        }

        let game = games[indexPath.row]
        cell.configure(with: game, index: indexPath.row)

        return cell
    }
}

// MARK: - UITableViewDelegate
extension GamesListViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let game = games[indexPath.row]
        showGameDetail(for: game, index: indexPath.row)
    }

    private func showGameDetail(for game: Game, index: Int) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        guard let detailVC = storyboard.instantiateViewController(
            withIdentifier: "GameDetailViewController"
        ) as? GameDetailViewController else {
            return
        }

        detailVC.gameTitle = game.title ?? "Без названия"
        detailVC.gameDescription = game.description ?? ""
        detailVC.gameImageName = "game\(index + 1)"
        detailVC.gameURL = game.gameURL ?? ""

        detailVC.modalPresentationStyle = .pageSheet

        if let sheet = detailVC.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
            sheet.prefersGrabberVisible = true
        }

        present(detailVC, animated: true)
    }
}
