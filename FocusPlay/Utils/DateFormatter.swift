//
//  DateFormatter.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import Foundation

let appDateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .short
    return formatter
}()
