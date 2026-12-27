public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAggregationBreakdown: Hashable, Sendable, JSON.Coded {
        public var buildAggregation: Int64
        public var buildAggregationCount: Int64
        public var buildLeafCollector: Int64
        public var buildLeafCollectorCount: Int64
        public var collect: Int64
        public var collectCount: Int64
        public var initialize: Int64
        public var initializeCount: Int64
        public var reduce: Int64
        public var reduceCount: Int64
        public var postCollection: Int64?
        public var postCollectionCount: Int64?

        public init(
            buildAggregation: Int64,
            buildAggregationCount: Int64,
            buildLeafCollector: Int64,
            buildLeafCollectorCount: Int64,
            collect: Int64,
            collectCount: Int64,
            initialize: Int64,
            initializeCount: Int64,
            reduce: Int64,
            reduceCount: Int64,
            postCollection: Int64? = nil,
            postCollectionCount: Int64? = nil
        ) {
            self.buildAggregation = buildAggregation
            self.buildAggregationCount = buildAggregationCount
            self.buildLeafCollector = buildLeafCollector
            self.buildLeafCollectorCount = buildLeafCollectorCount
            self.collect = collect
            self.collectCount = collectCount
            self.initialize = initialize
            self.initializeCount = initializeCount
            self.reduce = reduce
            self.reduceCount = reduceCount
            self.postCollection = postCollection
            self.postCollectionCount = postCollectionCount
        }
    }
}
