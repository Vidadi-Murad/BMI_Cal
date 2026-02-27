// Age Calculator
//  ViewController.swift
//  ScoreCal
//
//  Created by Vidadi Muradzada on 26.02.26.
//

import UIKit

class ViewController: UIViewController {

 
    @IBOutlet weak var firstTextField: UITextField!
    @IBOutlet weak var secondTextField: UITextField!
    @IBOutlet weak var resultLbl: UILabel!
    @IBOutlet weak var scndLbl: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        resultLbl.text = ""
        scndLbl.text = ""
    }

    
    @IBAction func btnSubmit(_ sender: UIButton) {
        let firstText = Float(firstTextField.text ?? "Unknown") ?? 0.0
        let secondText = Float(secondTextField.text ?? "Unknown") ?? 0.0
        
        let result = firstText / (secondText * secondText)
        let resultF = String(format: "%.2f", result)
        resultLbl.text = "\(resultF)"
        
        
            //bmiLabel.text = String(format: "%.2f", bmi)
        if result < 18.5 {
            scndLbl.text = "Under Weight"
        }else if result > 18.5 || result < 24.9 {
            scndLbl.text = "Normal Weight"
        }else if result > 25 || result < 29.9 {
            scndLbl.text = "Over Weight"
        }
    }
}


#Preview {
    ViewController()
}
