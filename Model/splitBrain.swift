//
//  splitBrain.swift
//  Tipsy
//
//  Created by Dev Aryan on 19/03/26.
//  Copyright © 2026 The App Brewery. All rights reserved.
//

class splitBrain{
    var amount:Double = 0.0
    var numberOfPeople:Int = 2
    var tip:Int = 0
    func calculateSplit()->Double{
        return (amount + (Double(tip)/100) * amount)/Double(numberOfPeople)
    }
    
    
}
