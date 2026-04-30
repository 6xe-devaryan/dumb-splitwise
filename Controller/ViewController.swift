import UIKit

class ViewController: UIViewController {
    
    var count = 2
    var calculation = splitBrain()

    @IBOutlet weak var splitNumberLabel: UILabel!
    @IBOutlet weak var twentyPctButton: UIButton!
    @IBOutlet weak var tenPctButton: UIButton!
    @IBOutlet weak var zeroPctButton: UIButton!
    @IBOutlet weak var billTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        overrideUserInterfaceStyle = .light
        splitNumberLabel.tintColor = UIColor.label
        twentyPctButton.isSelected = false
        tenPctButton.isSelected = false
        zeroPctButton.isSelected = true
        
        billTextField.keyboardType = .decimalPad
    }
    
    
    
    @IBAction func tipButtonSelected(_ sender: UIButton) {
        twentyPctButton.isSelected = false
        tenPctButton.isSelected = false
        zeroPctButton.isSelected = false
        
        sender.isSelected = true
        
        if sender.currentTitle == "20%" {
            calculation.tip = 20
        } else if sender.currentTitle == "10%" {
            calculation.tip = 10
        } else {
            calculation.tip = 0
        }
    }
    
    @IBAction func splitNumberPeopleButtonPressed(_ sender: UIStepper) {
        count = Int(sender.value)
        splitNumberLabel.text = "\(count)"
    }
    @IBAction func calculateButtonPressed(_ sender: UIButton) {
        
        view.endEditing(true)
        
        calculation.amount = Double(billTextField.text ?? "") ?? 0.0
        calculation.numberOfPeople = count
        
        performSegue(withIdentifier: "goToResults", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResults" {
            
            let destinationVC = segue.destination as! calculateViewController
            
            let result = calculation.calculateSplit()
            
            destinationVC.split = result
            destinationVC.people = count
            destinationVC.tip = calculation.tip
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }
}
