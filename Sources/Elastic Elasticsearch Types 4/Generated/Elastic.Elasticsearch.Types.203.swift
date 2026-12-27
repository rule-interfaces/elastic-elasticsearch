public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDetector: Hashable, Sendable, JSON.Coded {
        public var byFieldName: String?
        public var customRules: [Elastic.Elasticsearch.MlDetectionRule]?
        public var detectorDescription: String?
        public var detectorIndex: Int64?
        public var excludeFrequent: Elastic.Elasticsearch.MlDetector.ExcludeFrequent?
        public var fieldName: String?
        public var function: String?
        public var overFieldName: String?
        public var partitionFieldName: String?
        public var useNull: Bool?

        public init(
            byFieldName: String? = nil,
            customRules: [Elastic.Elasticsearch.MlDetectionRule]? = nil,
            detectorDescription: String? = nil,
            detectorIndex: Int64? = nil,
            excludeFrequent: Elastic.Elasticsearch.MlDetector.ExcludeFrequent? = nil,
            fieldName: String? = nil,
            function: String? = nil,
            overFieldName: String? = nil,
            partitionFieldName: String? = nil,
            useNull: Bool? = nil
        ) {
            self.byFieldName = byFieldName
            self.customRules = customRules
            self.detectorDescription = detectorDescription
            self.detectorIndex = detectorIndex
            self.excludeFrequent = excludeFrequent
            self.fieldName = fieldName
            self.function = function
            self.overFieldName = overFieldName
            self.partitionFieldName = partitionFieldName
            self.useNull = useNull
        }
    }
}

extension Elastic.Elasticsearch.MlDetector.ExcludeFrequent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "by": .by
            case "over": .over
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .by: "by"
        case .over: "over"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlDetector {
    public enum ExcludeFrequent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case by
        case over
        case other(String)
    }
}
