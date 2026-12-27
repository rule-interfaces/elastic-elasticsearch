public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicenseGetLicenseInformation: Hashable, Sendable, JSON.Coded {
        public var issueDate: Elastic.Elasticsearch.DateTime
        public var issueDateInMillis: Int64
        public var issuedTo: String
        public var issuer: String
        public var maxNodes: Elastic.Elasticsearch.LicenseGetLicenseInformation.MaxNodes
        public var status: Elastic.Elasticsearch.LicenseGetLicenseInformation.Status
        public var type: Elastic.Elasticsearch.LicenseGetLicenseInformation.TypeValue
        public var uid: String
        public var startDateInMillis: Int64
        public var expiryDate: Elastic.Elasticsearch.DateTime?
        public var expiryDateInMillis: Int64?
        public var maxResourceUnits: Elastic.Elasticsearch.LicenseGetLicenseInformation.MaxResourceUnits?

        public init(
            issueDate: Elastic.Elasticsearch.DateTime,
            issueDateInMillis: Int64,
            issuedTo: String,
            issuer: String,
            maxNodes: Elastic.Elasticsearch.LicenseGetLicenseInformation.MaxNodes,
            status: Elastic.Elasticsearch.LicenseGetLicenseInformation.Status,
            type: Elastic.Elasticsearch.LicenseGetLicenseInformation.TypeValue,
            uid: String,
            startDateInMillis: Int64,
            expiryDate: Elastic.Elasticsearch.DateTime? = nil,
            expiryDateInMillis: Int64? = nil,
            maxResourceUnits: Elastic.Elasticsearch.LicenseGetLicenseInformation.MaxResourceUnits? = nil
        ) {
            self.issueDate = issueDate
            self.issueDateInMillis = issueDateInMillis
            self.issuedTo = issuedTo
            self.issuer = issuer
            self.maxNodes = maxNodes
            self.status = status
            self.type = type
            self.uid = uid
            self.startDateInMillis = startDateInMillis
            self.expiryDate = expiryDate
            self.expiryDateInMillis = expiryDateInMillis
            self.maxResourceUnits = maxResourceUnits
        }
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation.MaxNodes {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation.MaxResourceUnits {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "valid": .valid
            case "invalid": .invalid
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .valid: "valid"
        case .invalid: "invalid"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing": .missing
            case "trial": .trial
            case "basic": .basic
            case "standard": .standard
            case "dev": .dev
            case "silver": .silver
            case "gold": .gold
            case "platinum": .platinum
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missing: "missing"
        case .trial: "trial"
        case .basic: "basic"
        case .standard: "standard"
        case .dev: "dev"
        case .silver: "silver"
        case .gold: "gold"
        case .platinum: "platinum"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation {
    public enum MaxNodes: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation {
    public enum MaxResourceUnits: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case valid
        case invalid
        case expired
        case other(String)
    }
}

extension Elastic.Elasticsearch.LicenseGetLicenseInformation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missing
        case trial
        case basic
        case standard
        case dev
        case silver
        case gold
        case platinum
        case enterprise
        case other(String)
    }
}
