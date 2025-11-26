//
//  ViewController.swift
//  Counter
//
//  Created by Анастасия Свиридова on 25.11.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var counterLabel: UILabel!    
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var resetButton: UIButton!
    @IBOutlet weak var historyTextView: UITextView!
    
    private var counter: Int = 0
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        print("viewDidLoad called")
        counterLabel.text = "0"
        historyTextView.text = "История изменений:"
        historyTextView.isEditable = false
        historyTextView.isScrollEnabled = true
        
        plusButton.backgroundColor = .red
        minusButton.backgroundColor = .blue
        resetButton.backgroundColor = .lightGray
        
        plusButton.setTitle("+", for: .normal)
        minusButton.setTitle("-", for: .normal)
        resetButton.setTitle("Сброс", for: .normal)
        
        plusButton.setTitleColor(.white, for: .normal)
        minusButton.setTitleColor(.white, for: .normal)
        resetButton.setTitleColor(.white, for: .normal)
    }
    
    @IBAction func plusButtonTapped(_ sender: Any) {
        counter += 1
        updateCounterLabel()
        appendHistory(text: "Значение изменено на +1")
    }
    
    @IBAction func minusButtonTapped(_ sender: Any) {
        if counter > 0 {
            counter -= 1
            updateCounterLabel()
            appendHistory(text: "Значение изменено на -1")
        } else {
            appendHistory(text: "Попытка уменьшить значение счётчика ниже 0")
        }
    }
    
    @IBAction func resetButtonTapped(_ sender: Any) {
        counter = 0
        updateCounterLabel()
        appendHistory(text: "Значение сброшено")
    }
    private func updateCounterLabel() {
        counterLabel.text = "Значение счётчика: \(counter)"
    }
    
    private func appendHistory(text: String) {
        let dateString = dateFormatter.string(from: Date())
        let newLine = "\n\(dateString): \(text)"
        historyTextView.text.append(newLine)
        let range = NSRange(location: historyTextView.text.count - 1, length: 1)
        historyTextView.scrollRangeToVisible(range)
    }
}

