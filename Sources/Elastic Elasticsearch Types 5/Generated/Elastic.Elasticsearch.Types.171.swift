public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestFingerprintProcessor: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var targetField: String?
        public var salt: String?
        public var method: Elastic.Elasticsearch.IngestFingerprintProcessor.Method?
        public var ignoreMissing: Bool?

        public init(
            fields: Elastic.Elasticsearch.Fields,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            targetField: String? = nil,
            salt: String? = nil,
            method: Elastic.Elasticsearch.IngestFingerprintProcessor.Method? = nil,
            ignoreMissing: Bool? = nil
        ) {
            self.fields = fields
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.targetField = targetField
            self.salt = salt
            self.method = method
            self.ignoreMissing = ignoreMissing
        }
    }
}

extension Elastic.Elasticsearch.IngestFingerprintProcessor.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MD5": .md5
            case "SHA-1": .sha1
            case "SHA-256": .sha256
            case "SHA-512": .sha512
            case "MurmurHash3": .murmurHash3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .md5: "MD5"
        case .sha1: "SHA-1"
        case .sha256: "SHA-256"
        case .sha512: "SHA-512"
        case .murmurHash3: "MurmurHash3"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestFingerprintProcessor {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case md5
        case sha1
        case sha256
        case sha512
        case murmurHash3
        case other(String)
    }
}
