public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTTestAggregation: Hashable, Sendable, JSON.Coded {
        public var a: Elastic.Elasticsearch.AggregationsTestPopulation?
        public var b: Elastic.Elasticsearch.AggregationsTestPopulation?
        public var type: Elastic.Elasticsearch.AggregationsTTestAggregation.TypeValue?

        public init(
            a: Elastic.Elasticsearch.AggregationsTestPopulation? = nil,
            b: Elastic.Elasticsearch.AggregationsTestPopulation? = nil,
            type: Elastic.Elasticsearch.AggregationsTTestAggregation.TypeValue? = nil
        ) {
            self.a = a
            self.b = b
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTTestAggregation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paired": .paired
            case "homoscedastic": .homoscedastic
            case "heteroscedastic": .heteroscedastic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paired: "paired"
        case .homoscedastic: "homoscedastic"
        case .heteroscedastic: "heteroscedastic"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTTestAggregation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paired
        case homoscedastic
        case heteroscedastic
        case other(String)
    }
}
