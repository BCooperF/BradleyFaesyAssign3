//
//  ReviewViewController.swift
//  BradleyFaesyAssign3
//
//  Created by Faesy, Bradley C. on 2/25/26.
//

import UIKit

class ReviewViewController: UIViewController {

	@IBOutlet var starButtons: [UIButton]!
	@IBOutlet weak var ratingLabel: UILabel!
	
	var selectedRating: Int = 0
	
	@IBAction func starTapped(_ sender: UIButton) {
		selectedRating = sender.tag
		updateStars()
	}
	
	@IBAction func submitTapped(_ sender: UIButton) {
		guard selectedRating > 0 else{
			let alert = UIAlertController(title: "Eroor", message: "Please Select Your Rating", preferredStyle: .alert)
			alert.addAction(UIAlertAction(title: "OK", style: .default))
			present(alert, animated: true)
			return
		}
		performSegue(withIdentifier: "Unwind To Home", sender: self)
	}
	
	func updateStars() {
		for button in starButtons {
			if button.tag <= selectedRating{
				button.setTitle("★", for: .normal)
			}else{
				button.setTitle("✰", for: .normal)
			}
		}
		ratingLabel.text = "Your Rating: \(selectedRating) / 5"
	}
	
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    

}
