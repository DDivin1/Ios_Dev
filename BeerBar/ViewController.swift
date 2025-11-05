//
//  ViewController.swift
//  BeerBar
//
//  Created by Dmitry  Divin on 1.11.25.
//

import UIKit

private enum Constants {
    static let labelFontSize: CGFloat = 17
    static let labelFontWeight: UIFont.Weight = .bold
    static let labelTextColor: UIColor = .black
    static let labelWidth: CGFloat = 60
    static let labelHeight: CGFloat = 50
    static let beerNameWidth: CGFloat = 80
    static let beerNameHeight: CGFloat = 50
    static let resultLabelFontSize: CGFloat = 12
    static let textAlignment: NSTextAlignment = .center
    
    static let buttonFontSize: CGFloat = 17
    static let buttonFontWeight: UIFont.Weight = .bold
    static let buttonTextColor: UIColor = .white
    static let buttonBackgroundColor: UIColor = .systemBlue
    static let buttonWidth: CGFloat = 35
    static let buttonHeight: CGFloat = 35
    static let minusButtonTitle: String = "-"
    static let plusButtonTitle: String = "+"
    static let minusOffset: CGFloat = 66
    static let plusOffset: CGFloat = 290
    
    static let buttonCornerRadius: CGFloat = 10
    
    static let openAndCloseButtonWeight: UIFont.Weight = .bold
    static let openAndCloseButtonWidth: CGFloat = 125
    static let openAndCloseButtonHeight: CGFloat = 50
    static let openButtonBackgroundColor: UIColor = .systemGreen
    static let closeButtonBackgroundColor: UIColor = .systemRed
    static let closeButtonOffset: CGFloat = 200
    
    static let sellButtonWeight: UIFont.Weight = .bold
    static let sellButtonWidth: CGFloat = 259
    static let sellButtonHeight: CGFloat = 67
    
    static let disabledButtonColor: UIColor = .systemGray
}

class ViewController: UIViewController {
    
    let beerManager = BeerManager.shared
    
    private let firstBeer: UILabel = {
        let firstBeer = UILabel()
        firstBeer.textAlignment = Constants.textAlignment
        firstBeer.font = .systemFont(
            ofSize: Constants.labelFontSize,
            weight: Constants.labelFontWeight
        )
        firstBeer.textColor = Constants.labelTextColor
        return firstBeer
    }()
    private let secondBeer: UILabel = {
        let secondBeer = UILabel()
        secondBeer.textAlignment = Constants.textAlignment
        secondBeer.font = .systemFont(
            ofSize: Constants.labelFontSize,
            weight: Constants.labelFontWeight
        )
        secondBeer.textColor = Constants.labelTextColor
        return secondBeer
    }()
    private let thirdBeer: UILabel = {
        let thirdBeer = UILabel()
        thirdBeer.textAlignment = Constants.textAlignment
        thirdBeer.font = .systemFont(
            ofSize: Constants.labelFontSize,
            weight: Constants.labelFontWeight
        )
        thirdBeer.textColor = Constants.labelTextColor
        return thirdBeer
    }()
    
    private let resultLabel: UILabel = {
        let resultLabel = UILabel()
        resultLabel.textAlignment = Constants.textAlignment
        resultLabel.font = .systemFont(
            ofSize: Constants.resultLabelFontSize,
            weight: Constants.labelFontWeight
        )
        resultLabel.textColor = Constants.labelTextColor
        resultLabel.numberOfLines = 0
        return resultLabel
    }()
    
    private let firstBeerCountLabel: UILabel = {
        let firstBeerCountLabel = UILabel()
        firstBeerCountLabel.textAlignment = Constants.textAlignment
        firstBeerCountLabel.font = .systemFont(
            ofSize: Constants.labelFontSize,
            weight: Constants.labelFontWeight
        )
        firstBeerCountLabel.textColor = Constants.labelTextColor
        return firstBeerCountLabel
    }()
    private let secondBeerCountLabel: UILabel = {
        let secondBeerCountLabel = UILabel()
        secondBeerCountLabel.textAlignment = Constants.textAlignment
        secondBeerCountLabel.font = .systemFont(
            ofSize: Constants.labelFontSize,
            weight: Constants.labelFontWeight
        )
        secondBeerCountLabel.textColor = Constants.labelTextColor
        return secondBeerCountLabel
    }()
    private let thirdBeerCountLabel: UILabel = {
        let thirdBeerCountLabel = UILabel()
        thirdBeerCountLabel.textAlignment = Constants.textAlignment
        thirdBeerCountLabel.font = .systemFont(
            ofSize: Constants.labelFontSize,
            weight: Constants.labelFontWeight
        )
        thirdBeerCountLabel.textColor = Constants.labelTextColor
        return thirdBeerCountLabel
    }()
    
    private let minusButton1: UIButton = {
        let minusButton1 = UIButton()
        minusButton1.setTitle(Constants.minusButtonTitle, for: .normal)
        minusButton1.setTitleColor(Constants.buttonTextColor, for: .normal)
        minusButton1.backgroundColor = Constants.buttonBackgroundColor
        minusButton1.layer.cornerRadius = Constants.buttonCornerRadius
        return minusButton1
    }()
    private let minusButton2: UIButton = {
        let minusButton2 = UIButton()
        minusButton2.setTitle(Constants.minusButtonTitle, for: .normal)
        minusButton2.setTitleColor(Constants.buttonTextColor, for: .normal)
        minusButton2.backgroundColor = Constants.buttonBackgroundColor
        minusButton2.layer.cornerRadius = Constants.buttonCornerRadius
        return minusButton2
    }()
    private let minusButton3: UIButton = {
        let minusButton3 = UIButton()
        minusButton3.setTitle(Constants.minusButtonTitle, for: .normal)
        minusButton3.setTitleColor(Constants.buttonTextColor, for: .normal)
        minusButton3.backgroundColor = Constants.buttonBackgroundColor
        minusButton3.layer.cornerRadius = Constants.buttonCornerRadius
        return minusButton3
    }()
    private let plusButton1: UIButton = {
        let plusButton1 = UIButton()
        plusButton1.setTitle(Constants.plusButtonTitle, for: .normal)
        plusButton1.setTitleColor(Constants.buttonTextColor, for: .normal)
        plusButton1.backgroundColor = Constants.buttonBackgroundColor
        plusButton1.layer.cornerRadius = Constants.buttonCornerRadius
        return plusButton1
        
    }()
    private let plusButton2: UIButton = {
        let plusButton2 = UIButton()
        plusButton2.setTitle(Constants.plusButtonTitle, for: .normal)
        plusButton2.setTitleColor(Constants.buttonTextColor, for: .normal)
        plusButton2.backgroundColor = Constants.buttonBackgroundColor
        plusButton2.layer.cornerRadius = Constants.buttonCornerRadius
        return plusButton2
    }()
    private let plusButton3: UIButton = {
        let plusButton3 = UIButton()
        plusButton3.setTitle(Constants.plusButtonTitle, for: .normal)
        plusButton3.setTitleColor(Constants.buttonTextColor, for: .normal)
        plusButton3.backgroundColor = Constants.buttonBackgroundColor
        plusButton3.layer.cornerRadius = Constants.buttonCornerRadius
        return plusButton3
    }()
    private let openButton: UIButton = {
        let openButton = UIButton()
        openButton.setTitle("Open", for: .normal)
        openButton.setTitleColor(Constants.buttonTextColor, for: .normal)
        openButton.backgroundColor = Constants.openButtonBackgroundColor
        openButton.layer.cornerRadius = Constants.buttonCornerRadius
        return openButton
    }()
    private let closeButton: UIButton = {
        let closeButton = UIButton()
        closeButton.setTitle("Close", for: .normal)
        closeButton.setTitleColor(Constants.buttonTextColor, for: .normal)
        closeButton.backgroundColor = Constants.closeButtonBackgroundColor
        closeButton.layer.cornerRadius = Constants.buttonCornerRadius
        return closeButton
    }()
    private let sellButton: UIButton = {
        let sellButton = UIButton()
        sellButton.setTitle("Sell", for: .normal)
        sellButton.setTitleColor(Constants.buttonTextColor, for: .normal)
        sellButton.backgroundColor = Constants.openButtonBackgroundColor
        sellButton.layer.cornerRadius = Constants.buttonCornerRadius
        return sellButton
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
        setupInitialState()
    }
    
    func setUpBeerLabels() {
        firstBeer.text = "\(beerManager.beers[0].beerName)"
        secondBeer.text = "\(beerManager.beers[1].beerName)"
        thirdBeer.text = "\(beerManager.beers[2].beerName)"
    }
    
    private func configureUI() {
        view.backgroundColor = .white
        
        view.addSubview(resultLabel)
        resultLabel.frame = CGRect(
            x: 12,
            y: 420,
            width: 360,
            height: 150
        )
        
        view.addSubview(firstBeer)
        firstBeer.frame = CGRect(
            x: 160,
            y: 60,
            width: Constants.beerNameWidth,
            height: Constants.beerNameHeight
        )
        view.addSubview(secondBeer)
        secondBeer.frame = CGRect(
            x: 160,
            y: 180,
            width: Constants.beerNameWidth,
            height: Constants.beerNameHeight
        )
        view.addSubview(thirdBeer)
        thirdBeer.frame = CGRect(
            x: 160,
            y: 300,
            width: Constants.beerNameWidth,
            height: Constants.beerNameHeight
        )
        
        view.addSubview(firstBeerCountLabel)
        firstBeerCountLabel.frame = CGRect(
            x: view.frame.width / 2 - Constants.labelWidth / 2,
            y: 100,
            width: Constants.labelWidth,
            height: Constants.labelHeight
        )
        view.addSubview(secondBeerCountLabel)
        secondBeerCountLabel.frame = CGRect(
            x: view.frame.width / 2 - Constants.labelWidth / 2,
            y: 240,
            width: Constants.labelWidth,
            height: Constants.labelHeight
        )
        view.addSubview(thirdBeerCountLabel)
        thirdBeerCountLabel.frame = CGRect(
            x: view.frame.width / 2 - Constants.labelWidth / 2,
            y: 380,
            width: Constants.labelWidth,
            height: Constants.labelHeight
        )
        
        view.addSubview(minusButton1)
        minusButton1.frame = CGRect(
            x: Constants.minusOffset,
            y: 105,
            width: Constants.buttonWidth,
            height: Constants.buttonHeight
        )
        let actionMinus1 = UIAction { _ in
            self.minusButton1Pressed()
        }
        minusButton1.addAction(actionMinus1, for: .touchUpInside)
        
        view.addSubview(minusButton2)
        minusButton2.frame = CGRect(
            x: Constants.minusOffset,
            y: 245,
            width: Constants.buttonWidth,
            height: Constants.buttonHeight
        )
        let actionMinus2 = UIAction { _ in
            self.minusButton2Pressed()
        }
        minusButton2.addAction(actionMinus2, for: .touchUpInside)
        
        view.addSubview(minusButton3)
        minusButton3.frame = CGRect(
            x: Constants.minusOffset,
            y: 385,
            width: Constants.buttonWidth,
            height: Constants.buttonHeight
        )
        let actionMinus3 = UIAction { _ in
            self.minusButton3Pressed()
        }
        minusButton3.addAction(actionMinus3, for: .touchUpInside)
        
        view.addSubview(plusButton1)
        plusButton1.frame = CGRect(
            x: Constants.plusOffset,
            y: 105,
            width: Constants.buttonWidth,
            height: Constants.buttonHeight
        )
        let actionPlus1 = UIAction { _ in
            self.plusButton1Pressed()
        }
        plusButton1.addAction(actionPlus1, for: .touchUpInside)
        
        view.addSubview(plusButton2)
        plusButton2.frame = CGRect(
            x: Constants.plusOffset,
            y: 245,
            width: Constants.buttonWidth,
            height: Constants.buttonHeight
        )
        let actionPlus2 = UIAction { _ in
            self.plusButton2Pressed()
        }
        plusButton2.addAction(actionPlus2, for: .touchUpInside)
        
        view.addSubview(plusButton3)
        plusButton3.frame = CGRect(
            x: Constants.plusOffset,
            y: 385,
            width: Constants.buttonWidth,
            height: Constants.buttonHeight
        )
        let actionPlus3 = UIAction { _ in
            self.plusButton3Pressed()
        }
        plusButton3.addAction(actionPlus3, for: .touchUpInside)
        
        view.addSubview(openButton)
        openButton.frame = CGRect(
            x: Constants.minusOffset,
            y: 580,
            width: Constants.openAndCloseButtonWidth,
            height: Constants.openAndCloseButtonHeight
        )
        let actionOpen = UIAction { _ in
            self.openButtonPressed()
        }
        openButton.addAction(actionOpen, for: .touchUpInside)
        
        view.addSubview(closeButton)
        closeButton.frame = CGRect(
            x: Constants.closeButtonOffset,
            y: 580,
            width: Constants.openAndCloseButtonWidth,
            height: Constants.openAndCloseButtonHeight
        )
        let actionClose = UIAction { _ in
            self.closeButtonPressed()
        }
        closeButton.addAction(actionClose, for: .touchUpInside)
        
        view.addSubview(sellButton)
        sellButton.frame = CGRect(
            x: Constants.minusOffset,
            y: 640,
            width: Constants.sellButtonWidth,
            height: Constants.sellButtonHeight
        )
        let actionSell = UIAction { _ in
            self.sellButtonPressed()
        }
        sellButton.addAction(actionSell, for: .touchUpInside)
        
        firstBeerCountLabel.text = "0"
        secondBeerCountLabel.text = "0"
        thirdBeerCountLabel.text = "0"
        
        setUpBeerLabels()
    }
    
    private func setupInitialState() {
        setShiftOpened(false)
        openButton.isEnabled = true
    }
    
    private func setShiftOpened(_ isOpened: Bool) {
        if isOpened {
            resultLabel.isHidden = true
            minusButton1.isEnabled = true
            minusButton2.isEnabled = true
            minusButton3.isEnabled = true
            plusButton1.isEnabled = true
            plusButton2.isEnabled = true
            plusButton3.isEnabled = true
            closeButton.isEnabled = true
            sellButton.isEnabled = false
            openButton.isEnabled = false
            
            updateButtonColors()
        } else {
            resultLabel.isHidden = true
            minusButton1.isEnabled = false
            minusButton2.isEnabled = false
            minusButton3.isEnabled = false
            plusButton1.isEnabled = false
            plusButton2.isEnabled = false
            plusButton3.isEnabled = false
            closeButton.isEnabled = false
            sellButton.isEnabled = false
            openButton.isEnabled = true
            
            updateButtonColors()
        }
    }
    
    private func updateButtonColors() {
        minusButton1.backgroundColor = minusButton1.isEnabled ? Constants.buttonBackgroundColor : Constants.disabledButtonColor
        minusButton2.backgroundColor = minusButton2.isEnabled ? Constants.buttonBackgroundColor : Constants.disabledButtonColor
        minusButton3.backgroundColor = minusButton3.isEnabled ? Constants.buttonBackgroundColor : Constants.disabledButtonColor
        
        plusButton1.backgroundColor = plusButton1.isEnabled ? Constants.buttonBackgroundColor : Constants.disabledButtonColor
        plusButton2.backgroundColor = plusButton2.isEnabled ? Constants.buttonBackgroundColor : Constants.disabledButtonColor
        plusButton3.backgroundColor = plusButton3.isEnabled ? Constants.buttonBackgroundColor : Constants.disabledButtonColor
        
        closeButton.backgroundColor = closeButton.isEnabled ? Constants.closeButtonBackgroundColor : Constants.disabledButtonColor
        sellButton.backgroundColor = sellButton.isEnabled ? Constants.openButtonBackgroundColor : Constants.disabledButtonColor
    }
    
    private func valueCheck() {
        if beerManager.hasSelectedBeers() {
            self.sellButton.isEnabled = true
        } else {
            self.sellButton.isEnabled = false
        }
        updateButtonColors()
    }
    
    private func minusButton1Pressed() {
        let result = beerManager.minusBeer1()
        firstBeerCountLabel.text = "\(result.count)"
        valueCheck()
    }
    
    private func minusButton2Pressed() {
        let result = beerManager.minusBeer2()
        secondBeerCountLabel.text = "\(result.count)"
        valueCheck()
    }
    
    private func minusButton3Pressed() {
        let result = beerManager.minusBeer3()
        thirdBeerCountLabel.text = "\(result.count)"
        valueCheck()
    }
    
    private func plusButton1Pressed() {
        let result = beerManager.plusBeer1()
        firstBeerCountLabel.text = "\(result.count)"
        valueCheck()
    }
    
    private func plusButton2Pressed() {
        let result = beerManager.plusBeer2()
        secondBeerCountLabel.text = "\(result.count)"
        valueCheck()
    }
    
    private func plusButton3Pressed() {
        let result = beerManager.plusBeer3()
        thirdBeerCountLabel.text = "\(result.count)"
        valueCheck()
    }
    
    private func openButtonPressed() {
        beerManager.resetDailyCounters()
        setShiftOpened(true)
        updateCountLabels()
    }
    
    private func closeButtonPressed() {
        let result = beerManager.generateDailyReport()
        resultLabel.text = result
        resultLabel.isHidden = false
        minusButton1.isEnabled = false
        minusButton2.isEnabled = false
        minusButton3.isEnabled = false
        plusButton1.isEnabled = false
        plusButton2.isEnabled = false
        plusButton3.isEnabled = false
        closeButton.isEnabled = false
        sellButton.isEnabled = false
        openButton.isEnabled = true
        updateButtonColors()
        beerManager.resetDailyCounters()
        updateCountLabels()
    }
    
    private func sellButtonPressed() {
        let result = beerManager.sellCount()
        resultLabel.text = result.resultText
        resultLabel.isHidden = false
        if result.shouldReset {
            updateCountLabels()
            valueCheck()
        }
    }
    
    private func updateCountLabels() {
        let quantities = beerManager.getCurrentQuantities()
        firstBeerCountLabel.text = "\(quantities.beer1)"
        secondBeerCountLabel.text = "\(quantities.beer2)"
        thirdBeerCountLabel.text = "\(quantities.beer3)"
    }
}
