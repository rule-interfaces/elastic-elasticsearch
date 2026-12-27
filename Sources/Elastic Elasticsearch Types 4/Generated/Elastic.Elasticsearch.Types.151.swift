public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamOptionsTemplate: Hashable, Sendable, JSON.Coded {
        public var failureStore: Elastic.Elasticsearch.IndicesDataStreamOptionsTemplate.FailureStore?

        public init(failureStore: Elastic.Elasticsearch.IndicesDataStreamOptionsTemplate.FailureStore? = nil) {
            self.failureStore = failureStore
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamOptionsTemplate.FailureStore {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .indicesDataStreamFailureStoreTemplate(try Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .indicesDataStreamFailureStoreTemplate(let value): try Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamOptionsTemplate {
    public enum FailureStore: Hashable, Sendable, JSON.Coded {
        indirect case indicesDataStreamFailureStoreTemplate(Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate)
        indirect case text(String)
        case other(JSON)
    }
}
