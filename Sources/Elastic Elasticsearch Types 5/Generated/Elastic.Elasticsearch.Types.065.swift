public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTermsAggregation: Hashable, Sendable, JSON.Coded {
        public var collectMode: Elastic.Elasticsearch.AggregationsTermsAggregation.CollectMode?
        public var exclude: Elastic.Elasticsearch.AggregationsTermsExclude?
        public var executionHint: Elastic.Elasticsearch.AggregationsTermsAggregation.ExecutionHint?
        public var field: String?
        public var include: Elastic.Elasticsearch.AggregationsTermsInclude?
        public var minDocCount: Int64?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var missingOrder: Elastic.Elasticsearch.AggregationsTermsAggregation.MissingOrder?
        public var missingBucket: Bool?
        public var valueType: String?
        public var order: Elastic.Elasticsearch.AggregationsAggregateOrder?
        public var script: Elastic.Elasticsearch.Script?
        public var shardMinDocCount: Int64?
        public var shardSize: Int64?
        public var showTermDocCountError: Bool?
        public var size: Int64?
        public var format: String?

        public init(
            collectMode: Elastic.Elasticsearch.AggregationsTermsAggregation.CollectMode? = nil,
            exclude: Elastic.Elasticsearch.AggregationsTermsExclude? = nil,
            executionHint: Elastic.Elasticsearch.AggregationsTermsAggregation.ExecutionHint? = nil,
            field: String? = nil,
            include: Elastic.Elasticsearch.AggregationsTermsInclude? = nil,
            minDocCount: Int64? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            missingOrder: Elastic.Elasticsearch.AggregationsTermsAggregation.MissingOrder? = nil,
            missingBucket: Bool? = nil,
            valueType: String? = nil,
            order: Elastic.Elasticsearch.AggregationsAggregateOrder? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            shardMinDocCount: Int64? = nil,
            shardSize: Int64? = nil,
            showTermDocCountError: Bool? = nil,
            size: Int64? = nil,
            format: String? = nil
        ) {
            self.collectMode = collectMode
            self.exclude = exclude
            self.executionHint = executionHint
            self.field = field
            self.include = include
            self.minDocCount = minDocCount
            self.missing = missing
            self.missingOrder = missingOrder
            self.missingBucket = missingBucket
            self.valueType = valueType
            self.order = order
            self.script = script
            self.shardMinDocCount = shardMinDocCount
            self.shardSize = shardSize
            self.showTermDocCountError = showTermDocCountError
            self.size = size
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTermsAggregation.CollectMode {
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

extension Elastic.Elasticsearch.AggregationsTermsAggregation.ExecutionHint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "map": .map
            case "global_ordinals": .globalOrdinals
            case "global_ordinals_hash": .globalOrdinalsHash
            case "global_ordinals_low_cardinality": .globalOrdinalsLowCardinality
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .map: "map"
        case .globalOrdinals: "global_ordinals"
        case .globalOrdinalsHash: "global_ordinals_hash"
        case .globalOrdinalsLowCardinality: "global_ordinals_low_cardinality"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTermsAggregation.MissingOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first": .first
            case "last": .last
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "first"
        case .last: "last"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTermsAggregation {
    public enum CollectMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case depthFirst
        case breadthFirst
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsTermsAggregation {
    public enum ExecutionHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case map
        case globalOrdinals
        case globalOrdinalsHash
        case globalOrdinalsLowCardinality
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsTermsAggregation {
    public enum MissingOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case last
        case `default`
        case other(String)
    }
}
