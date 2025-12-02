//
//  File.swift
//  basic-api
//
//  Created by Utkarsh  Mehta on 03/12/25.
//

import Foundation

enum Endpoint {
    case post
    
    var path: String {
        switch self {
        case .post:
            return "/posts"
        }
    }
}
