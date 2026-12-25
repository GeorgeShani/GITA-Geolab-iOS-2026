//
//  QuizGame.swift
//  Homework 07
//
//  Created by GeoLab on 25/12/2026.
//

import Foundation

class QuizGame {
    private let questions: [Question]
    private(set) var currentIndex = 0
    private(set) var score = 0
    
    init(questions: [Question]) {
        self.questions = questions
    }
    
    var totalQuestions: Int {
        return questions.count
    }
    
    var isFinished: Bool {
        return currentIndex >= totalQuestions
    }
    
    var currentQuestion: Question? {
        if isFinished {
            return nil
        }
        
        return questions[currentIndex]
    }
    
    var resultMessage: String {
        if score == totalQuestions {
            return "შესანიშნავია, ყველა პასუხი სწორია"
        } else if score * 2 >= totalQuestions {
            return "კარგი შედეგია"
        } else {
            return "სცადეთ კიდევ ერთხელ"
        }
    }
    
    func answer(_ index: Int) -> Bool {
        guard let question = currentQuestion else {
            return false
        }
        
        if index == question.correctIndex {
            score += 1
            return true
        }
        
        return false
    }
    
    func moveToNext() {
        if currentIndex >= totalQuestions {
            return
        }
        
        currentIndex += 1
    }
    
    func restart() {
        currentIndex = 0
        score = 0
    }
}
