//
// Names: Zoe Yu, Michael Garza, Jaylen Mosley, Joaquin Pena
// EIDs: hy7283, mag22743, jam28528, jap8338
// Course: 371L
// Description:
//

import UIKit
import FirebaseCore
import FirebaseFirestore

class ViewController: UIViewController {
    
    let db = Firestore.firestore()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    func isValidEmail(_ email: String) -> Bool {
       let emailRegEx =
           "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
       let emailPred = NSPredicate(format:"SELF MATCHES %@",
           emailRegEx)
       return emailPred.evaluate(with: email)
    }
      
    func isValidPassword(_ password: String) -> Bool {
       let minPasswordLength = 6
       return password.count >= minPasswordLength
    }

//    Auth.auth().currentUser contains the current user, if there is one.
//    Auth.auth().currentUser.email contains the userID (for email/password)

    func isUserLoggedIn() -> Bool {
//      return Auth.auth().currentUser != nil
        return false
    }

//    if isUserLoggedIn() {
//       // Show logout page
//    } else {
//       // Show login page
//    }

}

