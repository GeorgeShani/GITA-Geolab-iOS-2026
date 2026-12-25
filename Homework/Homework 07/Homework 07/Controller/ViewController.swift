//
//  ViewController.swift
//  Homework 07
//
//  Created by GeoLab on 25/12/2026.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var progressLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var questionLabel: UILabel!
    
    @IBOutlet weak var firstButton: UIButton!
    @IBOutlet weak var secondButton: UIButton!
    @IBOutlet weak var thirdButton: UIButton!
    
    @IBOutlet weak var feedbackLabel: UILabel!
    @IBOutlet weak var nextButton: UIButton!
    
    @IBOutlet weak var nameTextField: UITextField!
    
    private let game = QuizGame(questions: quizQuestions)
    
    private var hasValidName: Bool {
        let trimmed = nameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return !trimmed.isEmpty
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateScreen()
    }
    
    private func showQuestion(_ question: Question) {
        progressLabel.text = "კითხვა \(game.currentIndex + 1) / \(game.totalQuestions)"
        questionLabel.text = question.text
        
        firstButton.setTitle(question.options[0], for: .normal)
        secondButton.setTitle(question.options[1], for: .normal)
        thirdButton.setTitle(question.options[2], for: .normal)
        
        if hasValidName {
            feedbackLabel.text = "აირჩიეთ პასუხი"
            setAnswerButtonsEnabled(true)
        } else {
            feedbackLabel.text = "გთხოვთ, შეიყვანოთ სახელი"
            setAnswerButtonsEnabled(false)
        }
        
        feedbackLabel.textColor = .secondaryLabel
        nextButton.isEnabled = false
    }
    
    private func updateScreen() {
        scoreLabel.text = "ქულა: \(game.score)"
        if let question = game.currentQuestion {
            showQuestion(question)
        } else {
            showResult()
        }
    }
    
    private func showResult() {
        let trimmedName = nameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let scoreLine = "თქვენი შედეგი: \(game.score) / \(game.totalQuestions)"
        let fullHeader = trimmedName.isEmpty ? scoreLine : "\(trimmedName), \(scoreLine)"
        let message = "\(fullHeader)\n\(game.resultMessage)"

        let alert = UIAlertController(
            title: "ქვიზი დასრულდა",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "თავიდან დაწყება", style: .default) { _ in
            self.game.restart()
            self.updateScreen()
        })

        present(alert, animated: true)
    }
    
    @IBAction func answerTapped(_ sender: UIButton) {
        nameTextField.resignFirstResponder()
        
        let isCorrect = game.answer(sender.tag)
        
        if isCorrect {
            feedbackLabel.text = "სწორია"
            feedbackLabel.textColor = .systemGreen
        } else {
            feedbackLabel.text = "არასწორია"
            feedbackLabel.textColor = .systemRed
        }
        
        scoreLabel.text = "ქულა \(game.score)"
        
        firstButton.isEnabled = false
        secondButton.isEnabled = false
        thirdButton.isEnabled = false
        
        nextButton.isEnabled = true
    }
    
    @IBAction func nextTapped(_ sender: UIButton) {
        game.moveToNext()
        updateScreen()
    }
    
    @IBAction func nameChanged(_ sender: UITextField) {
        if !nextButton.isEnabled {
            setAnswerButtonsEnabled(hasValidName)
            feedbackLabel.text = hasValidName ? "აირჩიეთ პასუხი" : "გთხოვთ, შეიყვანოთ სახელი"
        }
    }

    private func setAnswerButtonsEnabled(_ isEnabled: Bool) {
        firstButton.isEnabled = isEnabled
        secondButton.isEnabled = isEnabled
        thirdButton.isEnabled = isEnabled
    }
}

