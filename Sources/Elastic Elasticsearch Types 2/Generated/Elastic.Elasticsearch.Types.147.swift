public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RrfRank: Hashable, Sendable, JSON.Coded {
        public var rankConstant: Int64?
        public var rankWindowSize: Int64?

        public init(rankConstant: Int64? = nil, rankWindowSize: Int64? = nil) {
            self.rankConstant = rankConstant
            self.rankWindowSize = rankWindowSize
        }
    }
}
