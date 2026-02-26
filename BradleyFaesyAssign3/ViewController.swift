//
//  ViewController.swift
//  BradleyFaesyAssign3
//
//  Created by Faesy, Bradley C. on 2/25/26.
//

import UIKit

class ViewController: UIViewController {

	@IBOutlet weak var cookieButton: UIButton!
	@IBOutlet weak var cakeButton: UIButton!
	@IBOutlet weak var toastButton: UIButton!
	@IBOutlet weak var ratingButton: UIButton!
	@IBOutlet weak var ratingLabel: UILabel!
	
	
	@IBAction func lemonCakeTapped(_ sender: UIButton) {
		let storyBoard = UIStoryboard(name: "Main", bundle: nil)
		
		let vc = storyBoard.instantiateViewController(withIdentifier: "DetailViewController") as! DetailViewController
		
		vc.dishName = "Lemon Cake"
		vc.dishImage = UIImage(named: "Lemon Cake")
		vc.dishText = "Food"
		
		navigationController?.pushViewController(vc, animated: true)
	}
	
	@IBAction func frenchToastSticksTapped(_ sender: UIButton) {
		let storyBoard = UIStoryboard(name: "Main", bundle: nil)
		
		let vc = storyBoard.instantiateViewController(withIdentifier: "DetailViewController") as! DetailViewController
		
		vc.dishName = "French Toast Sticks"
		vc.dishImage = UIImage(named: "French Toast Sticks")
		vc.dishText = "Food"
		
		navigationController?.pushViewController(vc, animated: true)
	}
	
	var rating: Int?
	@IBAction func unwindToHome(_ segue: UIStoryboardSegue) {
		if let source = segue.source as? ReviewViewController {
			rating = source.selectedRating
			ratingLabel.text = "Your Rating: \(rating) / 5"
		}
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
		
		cookieButton.layer.cornerRadius = 12
		cakeButton.layer.cornerRadius = 12
		toastButton.layer.cornerRadius = 12
	}


}

