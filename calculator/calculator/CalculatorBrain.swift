//
//  CalculatorBrain.swift
//  calculator
//
//  Created by 임완렬 on 7/19/25.
//

// CalculaorBrain File 은 Swift 파일로 여기는 Model 에 해당하는 파일로써
// UIKit 을 불러오면 안된다.

import Foundation // core Service 계층


class CalculatorBrain {
    private var accumulator: Double = 0.0 // 연산이 수행됨과 누적이 되어야한다. + 초기화도 해주어야한다.
    func setOperand(_ operand: Double) {
        accumulator = operand
    }
    
    // Dictionary 는 Swift 문법(제네릭 타입.) -> key 와 value를 잘 적어주면 된다.
    // 아래에서 key는 String(π같은 기호), value는 Double(.pi같은 실질적인 값)
    
    private var operations: Dictionary<String,Operation> = [
        // Dictionary는 대괄호를 써서 초기화가 가능하다.
        "π": Operation.Constant(.pi), // .pi,
        "e": Operation.Constant(exp(1.0)), // exp(1.0), // M_E도 되는데, 호환성 문제로 exp(1.0)이 더 안전하다.(자연상수 e)
        "±": Operation.UnaryOperation({-$0}), // 입력받은 값의 부호를 바꾸기 -> enum Operation 에서 UnaryOperation에서 입력받은 값이 double->double 인걸 아니까 굳이 적을필요없다.
        "√": Operation.UnaryOperation(sqrt),//sqrt,
        "cos": Operation.UnaryOperation(cos), // cos
        "*": Operation.BinaryOperation({$0 * $1}),
        "+": Operation.BinaryOperation({$0 + $1}),
        "-": Operation.BinaryOperation({$0 - $1}),
        "/": Operation.BinaryOperation({$0 / $1}),
        "=": Operation.Equals
    ]
    
    // enum은 class와 비슷하다. enum이란 별개의 값을 모아 놓은 세트다
    private enum Operation {
        case Constant(Double)
        case UnaryOperation((Double) -> Double) // 단항연산의 연관값인 함수. 연관값을 함수로 받아서 처리. 이 코드는 Double로 받아서 Double로 반환하는 코드다.
        case BinaryOperation((Double,Double) -> Double)
        case Equals
        
    }
    
    
    func performOperation(_ symbol: String) {
        if let operation = operations[symbol]{
            switch operation {
            case .Constant(let value):
                accumulator = value
            case .UnaryOperation(let foo):
                accumulator = foo(accumulator)
            case .BinaryOperation(let function):
                executePendingBinaryOperation()
                pending = PendingBinaryOperationInfo(binaryFunction: function, firstOperand: accumulator)
            case .Equals: // pending이 있는 경우만 accumulator을 set.
                executePendingBinaryOperation()
            }
            // 여기선 default를 사용하지않는다. 연산에서 나올수있는 4가지 경우의 수를 다 적었기 때문이다.
        }
    }
    
    
    private func executePendingBinaryOperation() { // 대기중인 이항연산 실행
        
        if pending != nil{
            accumulator = pending!.binaryFunction(pending!.firstOperand, accumulator) // pending 함수를 계산한 pending!, pending에 있는 binaryFunction을 호출.
            // 입력인자에는 pending!의 firstOperation와 현재 accumulator을 넣어준다.
            pending = nil
        }
    }
    
    private var pending : PendingBinaryOperationInfo?
    // 옵셔널로 만든이유: 내가 만약 곱셈이나 나눗셈 말고 이 중에 없는 걸 입력하면 그 시점에 pending은 nil 값이어야 한다. -> 가지고 있는게 생기면 그걸로 set.
    
    private struct PendingBinaryOperationInfo {
        var binaryFunction: (Double, Double) -> Double
        var firstOperand: Double
    }
    
    
    var result: Double {
        get {
            // button의 curentTitle Title은 읽기전용 프로퍼티
            // curentTitle Title은 UILabel 같은 것에서 값을 get 해왔다.
            // 하지만 여기선 다른 곳에서 값을 get 해와야 한다.
            return accumulator
        }
    }
    
}
