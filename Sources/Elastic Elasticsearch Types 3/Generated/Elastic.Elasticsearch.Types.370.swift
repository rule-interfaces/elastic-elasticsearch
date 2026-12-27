public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLearningToRankRescoreProfile: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var timeInNanos: Int64
        public let type: Elastic.Elasticsearch.SearchLearningToRankRescoreProfile.TypeValue
        public var breakdown: Elastic.Elasticsearch.SearchLearningToRankRescoreProfileBreakdown
        public var time: Elastic.Elasticsearch.Duration?
        public var debug: [String: JSON]?

        public init(
            description: String,
            timeInNanos: Int64,
            breakdown: Elastic.Elasticsearch.SearchLearningToRankRescoreProfileBreakdown,
            time: Elastic.Elasticsearch.Duration? = nil,
            debug: [String: JSON]? = nil
        ) {
            self.description = description
            self.timeInNanos = timeInNanos
            self.breakdown = breakdown
            self.time = time
            self.debug = debug
            self.type = .learningToRank
        }

        private init(
            description: String,
            timeInNanos: Int64,
            type: Elastic.Elasticsearch.SearchLearningToRankRescoreProfile.TypeValue,
            breakdown: Elastic.Elasticsearch.SearchLearningToRankRescoreProfileBreakdown,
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

extension Elastic.Elasticsearch.SearchLearningToRankRescoreProfile.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SearchLearningToRankRescoreProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case learningToRank = "learning_to_rank"
    }
}
