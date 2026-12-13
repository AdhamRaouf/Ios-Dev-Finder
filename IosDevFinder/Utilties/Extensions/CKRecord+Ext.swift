//
//  CKRecord+Ext.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 23/11/2026.
//

import CloudKit



extension CKRecord {
    func convertToDDGLocation() -> DDGLocation { DDGLocation(record: self) }
    func convertToDDGProfil() -> DDGProfile { DDGProfile(record: self) }
}
