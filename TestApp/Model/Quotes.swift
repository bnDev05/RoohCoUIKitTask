//
//  Quotes.swift
//  TestApp
//
//  Created by Behruz Norov on 07/04/26.
//

import Foundation

struct Quotes {
    let index: Int
    let author: String
    let quote: String
    let date: Date
    
    static func fetchQuotes() -> [Quotes] {
        [
            Quotes(index: 0, author: "Mark Cuban",
                   quote: "I wouldn’t be where I am now if I didn’t fail … a lot. The good, the bad, it’s all part of the success equation.",
                   date: createDate(day: 23, month: 8, year: 2008) ?? Date()),
            Quotes(index: 1, author: "Donald Trump",
                   quote: "Part of being a winner is knowing when enough is enough. Sometimes you have to give up the fight and walk away, and move on to something that’s more productive.",
                   date: createDate(day: 13, month: 3, year: 2008) ?? Date()),
            Quotes(index: 2, author: "Henry Ford",
                   quote: "If you think you can do a thing or think you can’t do a thing, you’re right.",
                   date: createDate(day: 25, month: 11, year: 2010) ?? Date()),
            Quotes(index: 3, author: "Ingvar Kamprad",
                   quote: "The most dangerous poison is the feeling of achievement. The antidote is to, every evening, think what can be done better tomorrow.",
                   date: createDate(day: 5, month: 1, year: 2011) ?? Date()),
            Quotes(index: 4, author: "H. Ross Perot",
                   quote: "Most people give up just when they’re about to achieve success. They quit on the one yard line. They give up at the last minute of the game, one footfrom a winning touchdown.",
                   date: createDate(day: 10, month: 10, year: 2011) ?? Date()),
            Quotes(index: 5, author: "Bill Gates",
                   quote: "It’s fine to celebrate success but it is more important to heed the lessons of failure.",
                   date: createDate(day: 11, month: 5, year: 2015) ?? Date()),
            Quotes(index: 6, author: "Dale Carnegie",
                   quote: "Develop success from failures. Discouragement and failure are two of the surest steppingstones to success.",
                   date: createDate(day: 18, month: 4, year: 2016) ?? Date()),
            Quotes(index: 7, author: "Sara Blakely",
                   quote: "Failure is not the outcome-failure is not trying. Don’t be afraid to fail.",
                   date: createDate(day: 28, month: 11, year: 2017) ?? Date()),
            Quotes(index: 8, author: "Jeff Bezos",
                   quote: "I knew that if I failed I wouldn’t regret that, but I knew the one thing I might regret is not trying.",
                   date: createDate(day: 18, month: 12, year: 2020) ?? Date()),
            Quotes(index: 9, author: "J. Paul Getty",
                   quote: "Formula for success: Rise early, work hard, strike oil.",
                   date: createDate(day: 15, month: 1, year: 2023) ?? Date()),
            Quotes(index: 10, author: "J.K. Rowling",
                   quote: "I was set free, because my greatest fear had already been realized, and I was still alive, and I still had a daughter whom I adored, and I had an old typewriter and a big idea. And so rock bottom became the solid foundation on which I rebuilt my life.",
                   date: createDate(day: 25, month: 1, year: 2025) ?? Date()),
            Quotes(index: 11, author: "Isabel dos Santos",
                   quote: "If you are hardworking and determined, you will make it and that’s the bottom line. I don’t believe in an easy way.",
                   date: createDate(day: 3, month: 3, year: 2025) ?? Date())
        ]
    }
    
    static func createDate(day: Int, month: Int, year: Int) -> Date? {
        var components = DateComponents()
        components.day = day
        components.month = month
        components.year = year

        return Calendar.current.date(from: components)
    }
}
