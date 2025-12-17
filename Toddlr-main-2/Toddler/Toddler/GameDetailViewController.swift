import UIKit

final class GameDetailViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var gameImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var descriptionTextView: UILabel!
    @IBOutlet private weak var playButton: UIButton!

    // MARK: - Properties
    var gameTitle: String = ""
    var gameDescription: String = ""
    var gameImageName: String = ""   
    var gameURL: String = ""

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateUI()
    }

    // MARK: - Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground

        gameImageView.layer.cornerRadius = 20
        gameImageView.clipsToBounds = true
        gameImageView.contentMode = .scaleAspectFit
        gameImageView.backgroundColor = .systemGray6

        titleLabel.font = UIFont.boldSystemFont(ofSize: 24)
        titleLabel.textAlignment = .center

        descriptionTextView.font = UIFont.systemFont(ofSize: 16)
        descriptionTextView.numberOfLines = 0


        playButton.layer.cornerRadius = 12
        playButton.backgroundColor = .systemBlue
        playButton.setTitle("Play Now!", for: .normal)
        playButton.setTitleColor(.white, for: .normal)
        playButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
    }

    private func updateUI() {
        titleLabel.text = gameTitle.isEmpty ? "Без названия" : gameTitle

        descriptionTextView.text = gameDescription.isEmpty
            ? "Описание отсутствует"
            : gameDescription

        if !gameImageName.isEmpty {
            gameImageView.image = UIImage(named: gameImageName)
        }
    }

    // MARK: - Actions
    @IBAction private func playButtonTapped(_ sender: UIButton) {
        guard !gameURL.isEmpty else {
            let alert = UIAlertController(
                title: "Ошибка",
                message: "Ссылка на игру недоступна",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        let webVC = GameWebViewController()
        webVC.gameURL = gameURL
        webVC.modalPresentationStyle = .fullScreen
        present(webVC, animated: true)
    }
}
