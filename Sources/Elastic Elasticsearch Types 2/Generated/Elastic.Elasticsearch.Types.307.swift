import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalHit: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String
        @Named("_score")
        public var score: Double

        public init(id: String, index: String, score: Double) {
            self.id = id
            self.index = index
            self.score = score
        }
    }
}
