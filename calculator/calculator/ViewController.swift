//
//  ViewController.swift
//  calculator
//
//  Created by 임완렬 on 7/15/25.
//

import UIKit

class ViewController: UIViewController { //UIViewController는 우리가 만든 controller는
    // UIViewController로부터 상속 받았음을 의미.
    // 모든 MVC Controller는 UIViewController를 상속 받아야한다.
    // 상속은 하나만 받을 수 있다
    
    @IBOutlet private weak var display: UILabel!
    // typr 이 UILabel
    
    private var userIsInTheMiddleOfTyping = false
    
    @IBAction private func touchDigit(_ sender: UIButton) {
        let digit = sender.currentTitle!
        if userIsInTheMiddleOfTyping {
            
            let textCurrentlyInDisplay = display.text!
            display.text = textCurrentlyInDisplay + digit // +로 digit과 연결 혹은 = nill 로 연결할수 있다.
        } else {
            display.text = digit
        }
        userIsInTheMiddleOfTyping = true
    }
    
    private var displayValue: Double { // 계산을 위한 property -> π가 string 으로 표시가 되는데, 계산기에서 모든 숫자는 Double 의 타입으로써 계싼이 되어야한다.
        get{
            return Double(display.text!)! // 변환이 안될수도 있기에 끝에 ! 를 찍어서 강제 추출해준다.
        }
        set{
            display.text = String(newValue) // string 으로 타입선언을 안해주면 double이 된다.
        }
    }
    
    
    private var brain = CalculatorBrain() // 아래 작동은 Model 에서 하기 위함.
    // controller 가 Model을 가지려면 직접 말을 할 수있어야 한다.
    
    @IBAction private func performOperation(_ sender: UIButton) {
        if userIsInTheMiddleOfTyping {
            brain.setOperand(displayValue)
        }
        
        userIsInTheMiddleOfTyping = false
        
        if let mathmaticalSymbol = sender.currentTitle{
            brain.performOperation(mathmaticalSymbol)
        }
        displayValue = brain.result
    }
    
}

