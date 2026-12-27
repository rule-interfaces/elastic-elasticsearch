public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherArrayCompareOpParams: Hashable, Sendable, JSON.Coded {
        public var quantifier: Elastic.Elasticsearch.WatcherArrayCompareOpParams.Quantifier
        public var value: Elastic.Elasticsearch.FieldValue

        public init(quantifier: Elastic.Elasticsearch.WatcherArrayCompareOpParams.Quantifier, value: Elastic.Elasticsearch.FieldValue) {
            self.quantifier = quantifier
            self.value = value
        }
    }
}

extension Elastic.Elasticsearch.WatcherArrayCompareOpParams.Quantifier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "some": .some
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .some: "some"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherArrayCompareOpParams {
    public enum Quantifier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case some
        case all
        case other(String)
    }
}
