//
//  User.swift
//  helpp
//
//  Created by رحاب فهد  on 03/11/1447 AH.
//

import Foundation

struct UserRecord: Codable {
    var fields: UserFields
}

struct UserFields: Codable {
    // هذه الحقول نستخدمها في الواجهة (SignUpView)
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var password: String = ""
    var phone: String = "" // تأكدي من إضافة هذا السطر
    var role: String = "User"
    var nationality: String = ""
    var campLocation: String = ""
    enum CodingKeys: String, CodingKey {
        // نربط firstName بـ Name الموجود في Airtable
        // ونتجاهل lastName عند الإرسال لأننا سندمجه يدوياً
        case firstName = "Name"
        case email, password, role, nationality, campLocation
    }
}
