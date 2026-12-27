public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum RRFRetrieverEntry: Hashable, Sendable, JSON.Coded {
        indirect case retrieverContainer(Elastic.Elasticsearch.RetrieverContainer)
        indirect case rrfRetrieverComponent(Elastic.Elasticsearch.RRFRetrieverComponent)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.RRFRetrieverEntry {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["retriever"]) { return .rrfRetrieverComponent(try Elastic.Elasticsearch.RRFRetrieverComponent.coder.parse(json: json)) }
                if json.isObject { return .retrieverContainer(try Elastic.Elasticsearch.RetrieverContainer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .retrieverContainer(let value): try Elastic.Elasticsearch.RetrieverContainer.coder.json(value)
                case .rrfRetrieverComponent(let value): try Elastic.Elasticsearch.RRFRetrieverComponent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
