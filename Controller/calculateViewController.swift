//
//  calculateViewController.swift
//  Tipsy
//
//  Created by Dev Aryan on 20/03/26.
//  Copyright © 2026 The App Brewery. All rights reserved.
//

import UIKit

class calculateViewController: UIViewController {
    
    var split: Double = 0.0
    var people: Int = 2
    var tip: Int = 0
    
    @IBOutlet weak var splitLabel: UILabel!
    @IBOutlet weak var totalLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        totalLabel.text = String(format: "%.2f", split)
        splitLabel.text = "Split between \(people) people, with \(tip)% tip"
    }
    
    @IBAction func recalculateButtonPressed(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
}
