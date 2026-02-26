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
		vc.dishText = "Preheat oven to 350°F. Grease a 9-inch cake pan. In a bowl, whisk together 1½ cups flour, 1 tsp baking powder, and ¼ tsp salt. In another bowl, beat ½ cup butter with 1 cup sugar until fluffy. Add 2 eggs, 1 tsp vanilla, 2 tbsp lemon zest, and ¼ cup lemon juice. Mix in the dry ingredients gradually. Pour into pan and bake for 25–30 minutes or until a toothpick comes out clean. Cool, then frost or dust with powdered sugar."
		
		navigationController?.pushViewController(vc, animated: true)
	}
	
	@IBAction func frenchToastSticksTapped(_ sender: UIButton) {
		let storyBoard = UIStoryboard(name: "Main", bundle: nil)
		
		let vc = storyBoard.instantiateViewController(withIdentifier: "DetailViewController") as! DetailViewController
		
		vc.dishName = "French Toast Sticks"
		vc.dishImage = UIImage(named: "French Toast Sticks")
		vc.dishText = "In a shallow bowl, whisk together 2 eggs, ½ cup milk, 1 tsp cinnamon, and 1 tsp vanilla. Cut 4 slices of bread into sticks. Dip each stick into the egg mixture, coating all sides. Heat butter in a skillet over medium heat. Cook sticks 2–3 minutes per side until golden brown. Serve warm with maple syrup or powdered sugar."
		
		navigationController?.pushViewController(vc, animated: true)
	}
	
	override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
		if segue.identifier == "showCookie"{
			let vc = segue.destination as! DetailViewController
			
			
			vc.dishName = "Peanut Butter Cookie"
			vc.dishImage = UIImage(named: "Peanut Butter Cookie")
			vc.dishText = "Preheat oven to 350°F. Mix 1 cup peanut butter, 1 cup sugar, and 1 egg until smooth. Roll into 1-inch balls and place on a baking sheet. Flatten slightly with a fork in a crisscross pattern. Bake for 10–12 minutes until edges are lightly golden. Let cool and enjoy!"
		}
	}
	
	var rating: Int?
	@IBAction func unwind(_ segue: UIStoryboardSegue) {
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

