public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchScriptRescoreProfile: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var timeInNanos: Int64
        public let type: Elastic.Elasticsearch.SearchScriptRescoreProfile.TypeValue
        public var breakdown: JSON
        public var time: Elastic.Elasticsearch.Duration?
        public var debug: [String: JSON]?

        public init(description: String, timeInNanos: Int64, breakdown: JSON, time: Elastic.Elasticsearch.Duration? = nil, debug: [String: JSON]? = nil) {
            self.description = description
            self.timeInNanos = timeInNanos
            self.breakdown = breakdown
            self.time = time
            self.debug = debug
            self.type = .script
        }

        private init(
            description: String,
            timeInNanos: Int64,
            type: Elastic.Elasticsearch.SearchScriptRescoreProfile.TypeValue,
            breakdown: JSON,
            time: Elastic.Elasticsearch.Duration?,
            debug: [String: JSON]?
        ) {
            self.description = description
            self.timeInNanos = timeInNanos
            self.type = type
            self.breakdown = breakdown
            self.time = time
            self.debug = debug
        }
    }
}

extension Elastic.Elasticsearch.SearchScriptRescoreProfile.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SearchScriptRescoreProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}
