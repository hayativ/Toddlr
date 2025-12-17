import UIKit

final class GameCell: UITableViewCell {

    // MARK: - Outlets
    @IBOutlet private weak var gameImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var gametypeLabel: UILabel!

    // MARK: - Lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    // MARK: - Setup
    private func setupUI() {
        gameImageView.layer.cornerRadius = 10
        gameImageView.clipsToBounds = true
        gameImageView.contentMode = .scaleAspectFill

        titleLabel.font = UIFont.boldSystemFont(ofSize: 16)

        gametypeLabel.font = UIFont.systemFont(ofSize: 14)
        gametypeLabel.textColor = .gray

        accessoryType = .disclosureIndicator
    }

    // MARK: - Configuration
    func configure(with game: Game, index: Int) {
        titleLabel.text = game.title ?? "Без названия"
        gametypeLabel.text = game.type ?? "—"

        let imageName = "game\(index + 1)"
        gameImageView.image = UIImage(named: imageName)
            ?? UIImage(systemName: "gamecontroller")
    }
}
