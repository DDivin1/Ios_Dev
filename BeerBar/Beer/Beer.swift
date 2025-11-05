//
//  Beer.swift
//  BeerBar
//
//  Created by Dmitry  Divin on 4.11.25.
//

 class Beer {
    
    var beerName : String
    var beerPrice: Int
    var beerQuantity: Int
    
    init(
        beerName: String,
        beerPrice: Int,
        beerQuantity: Int
    ) {
        self.beerName = beerName
        self.beerPrice = beerPrice
        self.beerQuantity = beerQuantity
        
    }
}
