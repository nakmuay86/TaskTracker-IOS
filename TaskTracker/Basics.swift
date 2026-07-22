//
//  Basics.swift
//  TaskTracker
//
//  Created by Eddie on 2026-07-22.
//

import Playgrounds

#Playground {
    
    var age: Int = 28
    var price: Double = 19.99
    var isActive: Bool = false
    var message: String = "Hello Wordl"
    
    var colors: [String] = ["Red", "Blue", "Orange"]
    colors.append("Yellow")
    
    var user: [String: String] = [
        "name": "Eddie",
        "Role": "Developer"
    ]
    
    func greet() {
        print("Hello Mudak!")
    }
    
    greet()
    
    func calculateTotal(price: Double, quantity: Int) -> Double{
        return price * Double(quantity)
    }
    calculateTotal(price: 9.99, quantity: 3)
}
