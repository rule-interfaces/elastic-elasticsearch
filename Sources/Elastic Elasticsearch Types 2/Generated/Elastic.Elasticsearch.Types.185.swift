import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalMetricExpectedReciprocalRank: Hashable, Sendable, JSON.Coded {
        public var maximumRelevance: Int64
        public var k: Int64?

        public init(maximumRelevance: Int64, k: Int64? = nil) {
            self.maximumRelevance = maximumRelevance
            self.k = k
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalUnratedDocument: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String

        public init(id: String, index: String) {
            self.id = id
            self.index = index
        }
    }
}
