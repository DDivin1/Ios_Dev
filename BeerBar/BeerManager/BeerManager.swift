//
//  BeerManager.swift
//  BeerBar
//
//  Created by Dmitry  Divin on 4.11.25.
//

final class BeerManager {
    
    static let shared = BeerManager()
    
    var beers: [Beer] = [
        Beer(beerName: "Pauliner", beerPrice: 7, beerQuantity: 100),
        Beer(beerName: "Mahou", beerPrice: 8, beerQuantity: 100),
        Beer(beerName: "Guinness", beerPrice: 9, beerQuantity: 100)
    ]
    
    var totalRevenue = 0
    var totalSell = 0
    
    var currentBeer1 = 0
    var currentBeer2 = 0
    var currentBeer3 = 0
    
    var dailyBeer1 = 0
    var dailyBeer2 = 0
    var dailyBeer3 = 0
    
    private init() {}
    
    func minusBeer1() -> (count: Int, message: String?) {
        if currentBeer1 > 0 {
            currentBeer1 -= 1
            return (currentBeer1, nil)
        } else {
            return (currentBeer1, "Нельзя продавать отрицательное количество пива!")
        }
    }
    
    func minusBeer2() -> (count: Int, message: String?) {
        if currentBeer2 > 0 {
            currentBeer2 -= 1
            return (currentBeer2, nil)
        } else {
            return (currentBeer2, "Нельзя продавать отрицательное количество пива!")
        }
    }
    
    func minusBeer3() -> (count: Int, message: String?) {
        if currentBeer3 > 0 {
            currentBeer3 -= 1
            return (currentBeer3, nil)
        } else {
            return (currentBeer3, "Нельзя продавать отрицательное количество пива!")
        }
    }
        
    func plusBeer1() -> (count: Int, message: String?) {
        if dailyBeer1 + currentBeer1 < beers[0].beerQuantity {
            currentBeer1 += 1
            return (currentBeer1, nil)
        } else {
            return (currentBeer1, "Пиво Pauliner закончилось! Максимум 100 бутылок в день")
        }
    }
    
    func plusBeer2() -> (count: Int, message: String?) {
        if dailyBeer2 + currentBeer2 < beers[1].beerQuantity {
            currentBeer2 += 1
            return (currentBeer2, nil)
        } else {
            return (currentBeer2, "Пиво Mahou закончилось! Максимум 100 бутылок в день")
        }
    }
    
    func plusBeer3() -> (count: Int, message: String?) {
        if dailyBeer3 + currentBeer3 < beers[2].beerQuantity {
            currentBeer3 += 1
            return (currentBeer3, nil)
        } else {
            return (currentBeer3, "Пиво Guinness закончилось! Максимум 100 бутылок в день")
        }
    }
    
    func sellCount() -> (resultText: String, shouldReset: Bool) {
        guard currentBeer1 > 0 || currentBeer2 > 0 || currentBeer3 > 0 else {
            return ("Не выбрано ни одного пива для продажи!", false)
        }
        
        let paulinerPrice = beers[0].beerPrice * currentBeer1
        let mahouPrice = beers[1].beerPrice * currentBeer2
        let guinnessPrice = beers[2].beerPrice * currentBeer3
        
        let currentSell = currentBeer1 + currentBeer2 + currentBeer3
        let currentRevenue = paulinerPrice + mahouPrice + guinnessPrice
        
        totalSell += currentSell
        totalRevenue += currentRevenue
        
        dailyBeer1 += currentBeer1
        dailyBeer2 += currentBeer2
        dailyBeer3 += currentBeer3
        
        var resultText = "Текущая продажа:\n"
        if currentBeer1 > 0 {
            resultText += "Pauliner: \(currentBeer1) шт. по \(beers[0].beerPrice) BYN = \(paulinerPrice) BYN\n"
        }
        if currentBeer2 > 0 {
            resultText += "Mahou: \(currentBeer2) шт. по \(beers[1].beerPrice) BYN = \(mahouPrice) BYN\n"
        }
        if currentBeer3 > 0 {
            resultText += "Guinness: \(currentBeer3) шт. по \(beers[2].beerPrice) BYN = \(guinnessPrice) BYN\n"
        }
        resultText += "Итого: \(currentRevenue) BYN"
        
        resetCurrentCounters()
        
        return (resultText, true)
    }
    
    
    func generateDailyReport() -> String {
        let paulinerRevenue = beers[0].beerPrice * dailyBeer1
        let mahouRevenue = beers[1].beerPrice * dailyBeer2
        let guinnessRevenue = beers[2].beerPrice * dailyBeer3
        
        let report = """
        ИТОГИ ЗА ДЕНЬ:
        
        Pauliner: \(dailyBeer1) шт. x \(beers[0].beerPrice) BYN = \(paulinerRevenue) BYN
        Mahou: \(dailyBeer2) шт. x \(beers[1].beerPrice) BYN = \(mahouRevenue) BYN
        Guinness: \(dailyBeer3) шт. x \(beers[2].beerPrice) BYN = \(guinnessRevenue) BYN
        
        Всего продано: \(totalSell) бутылок
        Общая выручка: \(totalRevenue) BYN
        
        Смена закрыта.
        """
        
        return report
    }
    
    func resetCurrentCounters() {
        currentBeer1 = 0
        currentBeer2 = 0
        currentBeer3 = 0
    }
    
    func resetDailyCounters() {
        totalRevenue = 0
        totalSell = 0
        currentBeer1 = 0
        currentBeer2 = 0
        currentBeer3 = 0
        dailyBeer1 = 0
        dailyBeer2 = 0
        dailyBeer3 = 0
    }
    
    func getCurrentQuantities() -> (beer1: Int, beer2: Int, beer3: Int) {
        return (currentBeer1, currentBeer2, currentBeer3)
    }
    
    func isBeerAvailable(beerIndex: Int) -> Bool {
        switch beerIndex {
        case 0: return dailyBeer1 < beers[0].beerQuantity
        case 1: return dailyBeer2 < beers[1].beerQuantity
        case 2: return dailyBeer3 < beers[2].beerQuantity
        default: return false
        }
    }
    
    func getRemainingQuantity(beerIndex: Int) -> Int {
        switch beerIndex {
        case 0: return beers[0].beerQuantity - dailyBeer1
        case 1: return beers[1].beerQuantity - dailyBeer2
        case 2: return beers[2].beerQuantity - dailyBeer3
        default: return 0
        }
    }
    func hasSelectedBeers() -> Bool {
        return currentBeer1 >= 1 || currentBeer2 >= 1 || currentBeer3 >= 1
    }
}
