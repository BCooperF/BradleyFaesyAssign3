//
//  DetailViewController.swift
//  BradleyFaesyAssign3
//
//  Created by Faesy, Bradley C. on 2/25/26.
//

import UIKit

class DetailViewController: UIViewController {

	@IBOutlet weak var dishLabel: UILabel!
	@IBOutlet weak var dishImageView: UIImageView!
	@IBOutlet weak var dishTextView: UITextView!
	
	var dishName: String?
	var dishImage: UIImage?
	var dishText: String?
	
	override func viewDidLoad() {
        super.viewDidLoad()
		
		dishLabel.text = dishName
		dishImageView.image = dishImage
		dishTextView.text = dishText
    }
	
	override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
		if segue.identifier == "showCookie"{
			let vc = segue.destination as! DetailViewController
			
			
			vc.dishName = "Peanut Butter Cookie"
			vc.dishImage = UIImage(named: "Peanut Butter Cookie")
			vc.dishText = "Food"
		}
	}

}
