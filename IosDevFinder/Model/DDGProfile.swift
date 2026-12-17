    //
    //  DDGProfile.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 19/11/2026.
    //

import Foundation
import CloudKit

struct DDGProfile: Identifiable {
    
    
    static let KFristName    = "fristName"
    static let KLastName     = "lastName"
    static let KAvatar       = "avatar"
    static let KCompanyName  = "companyName"
    static let KBio          = "bio"
    static let KIsCheckedIn  = "isCheckedIn"
    
    
    
    let id           : CKRecord.ID
    let fristName    : String
    let lastName     : String
    let avatar       : CKAsset!
    let companyName  : String
    let bio          : String
    let isCheckedIn  : CKRecord.Reference? = nil
    
    
    
    init(record: CKRecord) {
        id            = record.recordID
        fristName     = record[DDGProfile.KFristName]       as? String ?? "N/A"
        lastName      = record[DDGProfile.KLastName]        as? String ?? "N/A"
        avatar        = record[DDGProfile.KAvatar]          as? CKAsset
        companyName   = record[DDGProfile.KCompanyName]     as? String ?? "N/A"
        bio           = record[DDGProfile.KBio]             as? String ?? "N/A"
    }
    
}
