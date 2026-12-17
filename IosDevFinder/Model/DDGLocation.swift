    //
    //  DDGLocation.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 18/11/2026.
    //

import Foundation
import CloudKit
import SwiftUI

struct DDGLocation: Identifiable {
    
    
//    var id: CKRecord.ID { ckRecordID }
    
    static let KCkRecordID         = "ckRecordID"
    static let KName               = "name"
    static let KDescription        = "description"
    static let KSquareAsset        = "squareAsset"
    static let KBannerAsset        = "bannerAsset"
    static let KStringSquareAsset  = "StringSquareAsset"
    static let KStringBannerAsset  = "StringBannerAsset"
    static let KAddress            = "address"
    static let KLocation           = "location"
    static let KWebsiteURL         = "websiteURL"
    static let KPhoneNumber        = "phoneNumber"
    static let KImageName          = "imageName"
    static let KAttendees          = "attendees"
    
    
    let id                  : CKRecord.ID
    let name                : String
    let description         : String
    let squareAsset         : CKAsset!
    let bannerAsset         : CKAsset!
    let StringSquareAsset   : String
    let StringBannerAsset   : String
    let address             : String
    let location            : CLLocation
    let websiteURL          : String
    let phoneNumber         : String
    let attendees           : [DDGProfile]
    
    
    
    init(record: CKRecord) {
        id                  = record.recordID
        name                = record[DDGLocation.KName]               as? String ?? "N/A"
        description         = record[DDGLocation.KDescription]        as? String ?? "N/A"
        StringSquareAsset   = record[DDGLocation.KStringSquareAsset]  as? String ?? "N/A"
        StringBannerAsset   = record[DDGLocation.KStringBannerAsset]  as? String ?? "N/A"
        squareAsset         = record[DDGLocation.KSquareAsset]        as? CKAsset
        bannerAsset         = record[DDGLocation.KBannerAsset]        as? CKAsset
        address             = record[DDGLocation.KAddress]            as? String ?? "N/A"
        location            = record[DDGLocation.KLocation]           as? CLLocation ?? CLLocation(latitude: 0.0, longitude: 0.0)
        websiteURL          = record[DDGLocation.KWebsiteURL]         as? String ?? "N/A"
        phoneNumber         = record[DDGLocation.KPhoneNumber]        as? String ?? "N/A"
        attendees           = record[DDGLocation.KAttendees]          as? [DDGProfile] ?? []
        
    }
    
    
    
    var squareImage: UIImage {
        guard let squareAsset else { return PlaceholderImage.square }
        return squareAsset.convertToUIImage(in: .square)
    }
    
    var bannerImage: UIImage {
        guard let bannerAsset else { return PlaceholderImage.banner }
        return bannerAsset.convertToUIImage(in: .banner)
    }
    
    
    
}
