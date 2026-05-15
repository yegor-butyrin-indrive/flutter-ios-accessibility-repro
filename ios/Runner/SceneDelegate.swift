import Flutter
import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
  var window: UIWindow?

  func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    guard let windowScene = scene as? UIWindowScene else {
      return
    }
    guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
      preconditionFailure("Expected AppDelegate to own the cached FlutterEngine.")
    }

    let hostViewController = HostViewController(engine: appDelegate.flutterEngine)
    let navigationController = UINavigationController(rootViewController: hostViewController)
    let window = UIWindow(windowScene: windowScene)
    window.rootViewController = navigationController
    window.makeKeyAndVisible()
    self.window = window
  }
}

final class HostViewController: UIViewController {
  private let engine: FlutterEngine

  init(engine: FlutterEngine) {
    self.engine = engine
    super.init(nibName: nil, bundle: nil)
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) {
    fatalError("init(coder:) has not been implemented")
  }

  override func viewDidLoad() {
    super.viewDidLoad()

    title = "Native host"
    view.backgroundColor = .systemBackground
    configureLayout()
  }

  @objc private func openFlutterScreen() {
    let flutterViewController = FlutterViewController(
      engine: engine,
      nibName: nil,
      bundle: nil
    )
    flutterViewController.title = "Flutter profile"
    navigationController?.pushViewController(flutterViewController, animated: true)
  }

  private func configureLayout() {
    let titleLabel = UILabel()
    titleLabel.text = "Cached FlutterEngine repro"
    titleLabel.font = .preferredFont(forTextStyle: .title2)
    titleLabel.adjustsFontForContentSizeCategory = true
    titleLabel.numberOfLines = 0

    let detailsLabel = UILabel()
    detailsLabel.text = """
    Tap Open Flutter screen, inspect the Flutter fields with Accessibility \
    Inspector, go back, then open the Flutter screen again.
    """
    detailsLabel.font = .preferredFont(forTextStyle: .body)
    detailsLabel.adjustsFontForContentSizeCategory = true
    detailsLabel.numberOfLines = 0

    let openButton = UIButton(type: .system)
    openButton.setTitle("Open Flutter screen", for: .normal)
    openButton.titleLabel?.font = .preferredFont(forTextStyle: .headline)
    openButton.addTarget(
      self,
      action: #selector(openFlutterScreen),
      for: .touchUpInside
    )

    let stackView = UIStackView(arrangedSubviews: [
      titleLabel,
      detailsLabel,
      openButton,
    ])
    stackView.axis = .vertical
    stackView.alignment = .leading
    stackView.spacing = 20
    stackView.translatesAutoresizingMaskIntoConstraints = false

    view.addSubview(stackView)

    NSLayoutConstraint.activate([
      stackView.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
      stackView.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
      stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
      openButton.heightAnchor.constraint(greaterThanOrEqualToConstant: 44),
    ])
  }
}
