public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsSignificantTextAggregation: Hashable, Sendable, JSON.Coded {
        public var backgroundFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var chiSquare: Elastic.Elasticsearch.AggregationsChiSquareHeuristic?
        public var exclude: Elastic.Elasticsearch.AggregationsTermsExclude?
        public var executionHint: Elastic.Elasticsearch.AggregationsSignificantTextAggregation.ExecutionHint?
        public var field: String?
        public var filterDuplicateText: Bool?
        public var gnd: Elastic.Elasticsearch.AggregationsGoogleNormalizedDistanceHeuristic?
        public var include: Elastic.Elasticsearch.AggregationsTermsInclude?
        public var jlh: JSON?
        public var minDocCount: Int64?
        public var mutualInformation: Elastic.Elasticsearch.AggregationsMutualInformationHeuristic?
        public var percentage: JSON?
        public var scriptHeuristic: Elastic.Elasticsearch.AggregationsScriptedHeuristic?
        public var shardMinDocCount: Int64?
        public var shardSize: Int64?
        public var size: Int64?
        public var sourceFields: Elastic.Elasticsearch.Fields?

        public init(
            backgroundFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            chiSquare: Elastic.Elasticsearch.AggregationsChiSquareHeuristic? = nil,
            exclude: Elastic.Elasticsearch.AggregationsTermsExclude? = nil,
            executionHint: Elastic.Elasticsearch.AggregationsSignificantTextAggregation.ExecutionHint? = nil,
            field: String? = nil,
            filterDuplicateText: Bool? = nil,
            gnd: Elastic.Elasticsearch.AggregationsGoogleNormalizedDistanceHeuristic? = nil,
            include: Elastic.Elasticsearch.AggregationsTermsInclude? = nil,
            jlh: JSON? = nil,
            minDocCount: Int64? = nil,
            mutualInformation: Elastic.Elasticsearch.AggregationsMutualInformationHeuristic? = nil,
            percentage: JSON? = nil,
            scriptHeuristic: Elastic.Elasticsearch.AggregationsScriptedHeuristic? = nil,
            shardMinDocCount: Int64? = nil,
            shardSize: Int64? = nil,
            size: Int64? = nil,
            sourceFields: Elastic.Elasticsearch.Fields? = nil
        ) {
            self.backgroundFilter = backgroundFilter
            self.chiSquare = chiSquare
            self.exclude = exclude
            self.executionHint = executionHint
            self.field = field
            self.filterDuplicateText = filterDuplicateText
            self.gnd = gnd
            self.include = include
            self.jlh = jlh
            self.minDocCount = minDocCount
            self.mutualInformation = mutualInformation
            self.percentage = percentage
            self.scriptHeuristic = scriptHeuristic
            self.shardMinDocCount = shardMinDocCount
            self.shardSize = shardSize
            self.size = size
            self.sourceFields = sourceFields
        }
    }
}

extension Elastic.Elasticsearch.AggregationsSignificantTextAggregation.ExecutionHint {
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

extension Elastic.Elasticsearch.AggregationsSignificantTextAggregation {
    public enum ExecutionHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case map
        case globalOrdinals
        case globalOrdinalsHash
        case globalOrdinalsLowCardinality
        case other(String)
    }
}
