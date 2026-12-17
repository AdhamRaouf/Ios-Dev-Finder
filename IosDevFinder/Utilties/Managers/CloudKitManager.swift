    //
    //  CloudKitManager.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 23/11/2026.
    //

import CloudKit


struct CloudKitManager {
    
        // Flip to false once you have a developer account
    static let useMockData = true
    
    static func getLocation(completed: @escaping (Result<[DDGLocation], Error>) -> Void) {
        
        if useMockData {
            DispatchQueue.global().asyncAfter(deadline: .now() + 1.5) {
                let locations = LocationsMocData.locations.map { DDGLocation(record: $0) }
                completed(.success(locations))
            }
            return
        }
        
        let sortDescriptor = NSSortDescriptor(key: DDGLocation.KName, ascending: true)
        let query = CKQuery(recordType: Constants.DDGLocation, predicate: NSPredicate(value: true))
        query.sortDescriptors = [sortDescriptor]
        
        CKContainer.default().publicCloudDatabase.perform(query, inZoneWith: nil) { records, error in
            if let error = error {
                completed(.failure(error))
                return
            }
            
            guard let records = records else {
                completed(.success([]))
                return
            }
            
            let locations = records.map { $0.convertToDDGLocation()}
    
            completed(.success(locations))
        }
    }
}

