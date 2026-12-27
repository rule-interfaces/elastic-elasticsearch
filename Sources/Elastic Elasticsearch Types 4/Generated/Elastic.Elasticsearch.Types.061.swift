public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnEvalKnnEvalResult: Hashable, Sendable, JSON.Coded {
        public var knnSettings: Elastic.Elasticsearch.KnnEvalKnnEvalReportedSettings
        public var recall: Elastic.Elasticsearch.KnnEvalKnnEvalResult.Recall
        public var includedQueries: Int64
        public var excludedQueries: Int64
        public var tookMs: Int64
        public var vectorOps: Int64

        public init(
            knnSettings: Elastic.Elasticsearch.KnnEvalKnnEvalReportedSettings,
            recall: Elastic.Elasticsearch.KnnEvalKnnEvalResult.Recall,
            includedQueries: Int64,
            excludedQueries: Int64,
            tookMs: Int64,
            vectorOps: Int64
        ) {
            self.knnSettings = knnSettings
            self.recall = recall
            self.includedQueries = includedQueries
            self.excludedQueries = excludedQueries
            self.tookMs = tookMs
            self.vectorOps = vectorOps
        }
    }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalResult.Recall {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalResult {
    public enum Recall: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
