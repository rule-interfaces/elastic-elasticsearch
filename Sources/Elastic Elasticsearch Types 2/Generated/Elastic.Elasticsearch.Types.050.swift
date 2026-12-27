public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum MlDataframeAnalysisAnalyzedFields: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields.Full)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .full(try Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields.Full.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields.Full.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var includes: [String]?
        public var excludes: [String]?

        public init(includes: [String]? = nil, excludes: [String]? = nil) {
            self.includes = includes
            self.excludes = excludes
        }
    }
}
