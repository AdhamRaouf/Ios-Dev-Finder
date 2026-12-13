    //
    //  Constants.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 23/11/2026.
    //

import UIKit




enum Constants {
    static let DDGLocation = "DDGLocation"
    static let DDGProfile = "DDGProfile"
}


enum PlaceholderImage {
    static let avatar = UIImage(resource: .defaultAvatar)
    static let square = UIImage(resource: .defaultSquareAsset)
    static let banner = UIImage(resource: .defaultBannerAsset)
}



enum ImageDimension {
    case square, banner
    
    var placeholder: UIImage {
        switch self {
            case .square:
                return PlaceholderImage.square
            case .banner:
                return PlaceholderImage.banner
        }
    }
    
    
    
    static func getPlaceholder(for dimension: ImageDimension) -> UIImage {
        switch dimension {
            case .square:
                return PlaceholderImage.square
            case .banner:
                return PlaceholderImage.banner
        }
    }
    
}




