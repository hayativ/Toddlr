import UIKit
import WebKit

final class GameWebViewController: UIViewController {

    private var webView: WKWebView!
    var gameURL: String = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupWebView()
        loadGame()
    }

    // MARK: - UI

    private func setupUI() {
        view.backgroundColor = .black

        // Кнопка выхода
        let exitButton = UIButton(type: .system)
        exitButton.setImage(UIImage(systemName: "xmark.circle.fill"), for: .normal)
        exitButton.tintColor = .white
        exitButton.translatesAutoresizingMaskIntoConstraints = false
        exitButton.addTarget(self, action: #selector(exitTapped), for: .touchUpInside)

        view.addSubview(exitButton)

        NSLayoutConstraint.activate([
            exitButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            exitButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            exitButton.widthAnchor.constraint(equalToConstant: 32),
            exitButton.heightAnchor.constraint(equalToConstant: 32)
        ])
    }

    // MARK: - WebView

    private func setupWebView() {
        let config = WKWebViewConfiguration()
        config.defaultWebpagePreferences.allowsContentJavaScript = true

        webView = WKWebView(frame: .zero, configuration: config)
        webView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(webView)
        view.sendSubviewToBack(webView)

        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func loadGame() {
        guard let url = URL(string: gameURL) else { return }
        webView.load(URLRequest(url: url))
    }

    // MARK: - Actions

    @objc private func exitTapped() {
        // Останавливаем игру
        webView.stopLoading()
        webView.loadHTMLString("", baseURL: nil)

        // Закрываем экран
        dismiss(animated: true)
    }
}
