//
//  ChienImage.swift
//  ChienAPI
//
//  Created by apprenant74 on 24/10/2025.
//

import Foundation
import SwiftUI
import SwiftData

@Model
class ChienImage {
    var id : UUID
    var imageURL: URL
    
    init(imageURL:URL){
        self.id = UUID()
        self.imageURL = imageURL
    }
}
