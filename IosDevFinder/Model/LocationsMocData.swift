    //
    //  LocationsMocData.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 19/11/2026.
    //

import CloudKit
import SwiftUI



struct LocationsMocData {
    
    static var location: CKRecord {
        let record = CKRecord(recordType: Constants.DDGLocation)
        record[DDGLocation.KName]              = "sean's Grill"
        record[DDGLocation.KDescription]       = "This is a test decription. Isn't it awesome. Not sure how long to make it to test the 3 lines."
        record[DDGLocation.KAddress]           = "123 Main Street"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.331516, longitude: -121.891054)
        record[DDGLocation.KWebsiteURL]        = "https://seanallen.co"
        record[DDGLocation.KPhoneNumber]       = "01221433106"
        record[DDGLocation.KStringBannerAsset] = "default-banner-asset"
        record[DDGLocation.KStringSquareAsset] = "default-square-asset"
        return record
    }
    
    
    static var ScottSeafood: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "Scott's Seafood"
        record[DDGLocation.KDescription]       = "Scott's Seafood has been a Bay Area Tradition since 1976. Scott's Seafood is known for some of the best and freshest seafood on the West Coast."
        record[DDGLocation.KAddress]           = "200 S 1st St #10"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.332856, longitude: -121.887956)
        record[DDGLocation.KWebsiteURL]        = "https://www.scot"
        record[DDGLocation.KPhoneNumber]       = "408-971-1700"
        record[DDGLocation.KStringBannerAsset] = "scotts-banner"
        record[DDGLocation.KStringSquareAsset] = "scotts-square"
        
        return record
    }
    
    
    static var OriginalJoes: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "Original Joe's"
        record[DDGLocation.KDescription]       = "We specialize in traditional, authentic Italian food prepared as our family always has, & served with San Francisco flair & a smile!"
        record[DDGLocation.KAddress]           = "301 S 1st St"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.331219, longitude: -121.887122)
        record[DDGLocation.KWebsiteURL]        = "https://www.sanj"
        record[DDGLocation.KPhoneNumber]       = "408-292-7030"
        record[DDGLocation.KStringBannerAsset] = "joes-banner"
        record[DDGLocation.KStringSquareAsset] = "joes-square"
        
        return record
    }
    
    
    static var GraceDeliAndCafe: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "Grace Deli & Cafe"
        record[DDGLocation.KDescription]       = "The menu is inspired by fresh ingredients, and each sandwich is tastefully handcrafted upon order. Warm homemade soups and organic salads."
        record[DDGLocation.KAddress]           = "303 S Almaden Blvd"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.328625, longitude: -121.891437)
        record[DDGLocation.KWebsiteURL]        = "https://grace303"
        record[DDGLocation.KPhoneNumber]       = "408-795-1200"
        record[DDGLocation.KStringBannerAsset] = "grace-banner"
        record[DDGLocation.KStringSquareAsset] = "grace-square"
        
        return record
    }
    
    
    static var MezcalRestaurant: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "Mezcal Restaurant"
        record[DDGLocation.KDescription]       = "Mezcal Restaurant specializes in three Oaxacan sauces - Estofado, Coloradito and Mole Negro - all family recipes that have been passed down generations."
        record[DDGLocation.KAddress]           = "25 W San Fernando St"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.334233, longitude: -121.889657)
        record[DDGLocation.KWebsiteURL]        = "https://mezcalre:"
        record[DDGLocation.KPhoneNumber]       = "408-283-9595"
        record[DDGLocation.KStringBannerAsset] = "mezcal-banner"
        record[DDGLocation.KStringSquareAsset] = "mezcal-square"
        
        return record
    }
    
    
    static var ACKitchenAndLounge: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "AC Kitchen & Lounge"
        record[DDGLocation.KDescription]       = "Thrill your palate with diverse and delectable dining for breakfast and dinner at AC Kitchen & Lounge."
        record[DDGLocation.KAddress]           = "350 W Santa Clara St"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.333311, longitude: -121.895999)
        record[DDGLocation.KWebsiteURL]        = "https://www.mar"
        record[DDGLocation.KPhoneNumber]       = "408-924-0900"
        record[DDGLocation.KStringBannerAsset] = "ac-lounge-banner"
        record[DDGLocation.KStringSquareAsset] = "ac-lounge-square"
        
        return record
    }
    
    
    static var TheOldSpaghettiFactory: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "The Old Spaghetti Factory"
        record[DDGLocation.KDescription]       = "The Old Spaghetti Factory has been proudly serving delicious 3 course meals since 1969. Family owned and operated, we're committed to exceptional service."
        record[DDGLocation.KAddress]           = "51 N San Pedro St"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.335905, longitude: -121.893981)
        record[DDGLocation.KWebsiteURL]        = "https://www.osf"
        record[DDGLocation.KPhoneNumber]       = "408-288-7488"
        record[DDGLocation.KStringBannerAsset] = "spaghetti-banner"
        record[DDGLocation.KStringSquareAsset] = "spaghetti-square"
        
        return record
    }
    
    
    static var Chipotle: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "Chipotle"
        record[DDGLocation.KDescription]       = "It's Chipotle. Enough said."
        record[DDGLocation.KAddress]           = "1 S Market St Ste 40"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.334967, longitude: -121.892566)
        record[DDGLocation.KWebsiteURL]        = "https://locations."
        record[DDGLocation.KPhoneNumber]       = "408-938-0919"
        record[DDGLocation.KStringBannerAsset] = "chipotle-banner"
        record[DDGLocation.KStringSquareAsset] = "chipotle-square"
        
        return record
    }
    
    
    static var PeggySues50sDinerAndBar: CKRecord {
        let record = CKRecord(recordType: "DDGLocation")
        record[DDGLocation.KName]              = "Peggy Sue's 50's Diner & Bar"
        record[DDGLocation.KDescription]       = "1950s inspired restaurant that allows our guests to take a step back in time to the days of drive-in movies, rock 'n roll, and milkshakes."
        record[DDGLocation.KAddress]           = "185 Park Ave #183"
        record[DDGLocation.KLocation]          = CLLocation(latitude: 37.331836, longitude: -121.891043)
        record[DDGLocation.KWebsiteURL]        = "http://www.pegg"
        record[DDGLocation.KPhoneNumber]       = "408-294-0252"
        record[DDGLocation.KStringBannerAsset] = "peggy-banner"
        record[DDGLocation.KStringSquareAsset] = "peggy-square"
        
        return record
    }
    
    
    
    static let baseLocations: [CKRecord] = [location, ScottSeafood, OriginalJoes, GraceDeliAndCafe, MezcalRestaurant, ACKitchenAndLounge, TheOldSpaghettiFactory, Chipotle, PeggySues50sDinerAndBar]
    
    static let locations: [CKRecord] = (0..<1).flatMap { _ in
        [location, ScottSeafood, OriginalJoes, GraceDeliAndCafe, MezcalRestaurant,
         ACKitchenAndLounge, TheOldSpaghettiFactory, Chipotle, PeggySues50sDinerAndBar]
    }
    
    
}

