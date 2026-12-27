public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchDfsStatisticsBreakdown: Hashable, Sendable, JSON.Coded {
        public var collectionStatistics: Int64
        public var collectionStatisticsCount: Int64
        public var createWeight: Int64
        public var createWeightCount: Int64
        public var rewrite: Int64
        public var rewriteCount: Int64
        public var termStatistics: Int64
        public var termStatisticsCount: Int64

        public init(
            collectionStatistics: Int64,
            collectionStatisticsCount: Int64,
            createWeight: Int64,
            createWeightCount: Int64,
            rewrite: Int64,
            rewriteCount: Int64,
            termStatistics: Int64,
            termStatisticsCount: Int64
        ) {
            self.collectionStatistics = collectionStatistics
            self.collectionStatisticsCount = collectionStatisticsCount
            self.createWeight = createWeight
            self.createWeightCount = createWeightCount
            self.rewrite = rewrite
            self.rewriteCount = rewriteCount
            self.termStatistics = termStatistics
            self.termStatisticsCount = termStatisticsCount
        }
    }
}
