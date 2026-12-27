public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicenseLicense: Hashable, Sendable, JSON.Coded {
        public var expiryDateInMillis: Int64
        public var issueDateInMillis: Int64
        public var issuedTo: String
        public var issuer: String
        public var signature: String
        public var type: Elastic.Elasticsearch.LicenseLicense.TypeValue
        public var uid: String
        public var startDateInMillis: Int64?
        public var maxNodes: Elastic.Elasticsearch.LicenseLicense.MaxNodes?
        public var maxResourceUnits: Int64?

        public init(
            expiryDateInMillis: Int64,
            issueDateInMillis: Int64,
            issuedTo: String,
            issuer: String,
            signature: String,
            type: Elastic.Elasticsearch.LicenseLicense.TypeValue,
            uid: String,
            startDateInMillis: Int64? = nil,
            maxNodes: Elastic.Elasticsearch.LicenseLicense.MaxNodes? = nil,
            maxResourceUnits: Int64? = nil
        ) {
            self.expiryDateInMillis = expiryDateInMillis
            self.issueDateInMillis = issueDateInMillis
            self.issuedTo = issuedTo
            self.issuer = issuer
            self.signature = signature
            self.type = type
            self.uid = uid
            self.startDateInMillis = startDateInMillis
            self.maxNodes = maxNodes
            self.maxResourceUnits = maxResourceUnits
        }
    }
}

extension Elastic.Elasticsearch.LicenseLicense.MaxNodes {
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

extension Elastic.Elasticsearch.LicenseLicense.TypeValue {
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

extension Elastic.Elasticsearch.LicenseLicense {
    public enum MaxNodes: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.LicenseLicense {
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
