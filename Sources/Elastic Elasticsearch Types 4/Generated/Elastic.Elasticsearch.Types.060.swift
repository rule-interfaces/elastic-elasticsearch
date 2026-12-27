public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum KnnEvalKnnEvalQuerySource: Hashable, Sendable, JSON.Coded {
        indirect case knnEvalKnnEvalDocsQuerySource(Elastic.Elasticsearch.KnnEvalKnnEvalDocsQuerySource)
        indirect case knnEvalKnnEvalVectorsQuerySource(Elastic.Elasticsearch.KnnEvalKnnEvalVectorsQuerySource)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalQuerySource {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["from"] == .string("docs") { return .knnEvalKnnEvalDocsQuerySource(try Elastic.Elasticsearch.KnnEvalKnnEvalDocsQuerySource.coder.parse(json: json)) }
                if json.isObject && json["from"] == .string("vectors") { return .knnEvalKnnEvalVectorsQuerySource(try Elastic.Elasticsearch.KnnEvalKnnEvalVectorsQuerySource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .knnEvalKnnEvalDocsQuerySource(let value): try Elastic.Elasticsearch.KnnEvalKnnEvalDocsQuerySource.coder.json(value)
                case .knnEvalKnnEvalVectorsQuerySource(let value): try Elastic.Elasticsearch.KnnEvalKnnEvalVectorsQuerySource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
