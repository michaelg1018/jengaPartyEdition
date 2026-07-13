//
// Names: Zoe Yu, Michael Garza, Jaylen Mosley, Joaquin Pena
// EIDs: hy7283, mag22743, jam28528, jap8338
// Course: 371L
// Description: 
//

import UIKit
import FirebaseFirestore
import FirebaseAuth

class DareCreateVC: UIViewController, UITabBarDelegate, UITableViewDataSource {
    var dareList:[DareObject] = []
    let db = Firestore.firestore()
    var userID = ""
    let dareId = "dare"
    
    //creating box
    var createBox:String = ""
    var iconSelection = -1
    var timedToggle = false
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dareList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: dareId, for: indexPath)
        let currentDare = dareList[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = currentDare.description
        // stylize, put associated icon
        cell.contentConfiguration = content
        return cell
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    func dareCreate() { //Place holder
        var newDare = DareObject(description: createBox, icon: iconSelection, timed: timedToggle)
        dareList.append(newDare)
        timedToggle = false
        //table.reloadData()
    }
    
    
}
