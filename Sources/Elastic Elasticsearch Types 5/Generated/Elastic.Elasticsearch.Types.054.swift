public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMultiTermsAggregation: Hashable, Sendable, JSON.Coded {
        public var terms: [Elastic.Elasticsearch.AggregationsMultiTermLookup]
        public var collectMode: Elastic.Elasticsearch.AggregationsMultiTermsAggregation.CollectMode?
        public var order: Elastic.Elasticsearch.AggregationsAggregateOrder?
        public var minDocCount: Int64?
        public var shardMinDocCount: Int64?
        public var shardSize: Int64?
        public var showTermDocCountError: Bool?
        public var size: Int64?

        public init(
            terms: [Elastic.Elasticsearch.AggregationsMultiTermLookup],
            collectMode: Elastic.Elasticsearch.AggregationsMultiTermsAggregation.CollectMode? = nil,
            order: Elastic.Elasticsearch.AggregationsAggregateOrder? = nil,
            minDocCount: Int64? = nil,
            shardMinDocCount: Int64? = nil,
            shardSize: Int64? = nil,
            showTermDocCountError: Bool? = nil,
            size: Int64? = nil
        ) {
            self.terms = terms
            self.collectMode = collectMode
            self.order = order
            self.minDocCount = minDocCount
            self.shardMinDocCount = shardMinDocCount
            self.shardSize = shardSize
            self.showTermDocCountError = showTermDocCountError
            self.size = size
        }
    }
}

extension Elastic.Elasticsearch.AggregationsMultiTermsAggregation.CollectMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "depth_first": .depthFirst
            case "breadth_first": .breadthFirst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .depthFirst: "depth_first"
        case .breadthFirst: "breadth_first"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsMultiTermsAggregation {
    public enum CollectMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case depthFirst
        case breadthFirst
        case other(String)
    }
}
