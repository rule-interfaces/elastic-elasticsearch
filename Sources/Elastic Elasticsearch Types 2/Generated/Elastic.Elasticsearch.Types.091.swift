public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackInfoMinimalLicenseInformation: Hashable, Sendable, JSON.Coded {
        public var expiryDateInMillis: Int64
        public var mode: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.Mode
        public var status: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.Status
        public var type: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.TypeValue
        public var uid: String

        public init(
            expiryDateInMillis: Int64,
            mode: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.Mode,
            status: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.Status,
            type: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.TypeValue,
            uid: String
        ) {
            self.expiryDateInMillis = expiryDateInMillis
            self.mode = mode
            self.status = status
            self.type = type
            self.uid = uid
        }
    }
}

extension Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.Mode {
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

extension Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.Status {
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

extension Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation.TypeValue {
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

extension Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case valid
        case invalid
        case expired
        case other(String)
    }
}

extension Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation {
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
