import UIKit

class MainViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Убираем заголовок в navigation bar
        title = ""
        
        // Прячем navigation bar на главном экране
        navigationController?.setNavigationBarHidden(true, animated: false)
        print("NAV =", navigationController as Any)

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    
}
