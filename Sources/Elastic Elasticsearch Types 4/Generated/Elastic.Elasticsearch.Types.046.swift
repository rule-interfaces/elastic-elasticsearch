public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSegmentsIndexSegment: Hashable, Sendable, JSON.Coded {
        public var shards: [String: Elastic.Elasticsearch.IndicesSegmentsIndexSegment.Shards]

        public init(shards: [String: Elastic.Elasticsearch.IndicesSegmentsIndexSegment.Shards]) {
            self.shards = shards
        }
    }
}

extension Elastic.Elasticsearch.IndicesSegmentsIndexSegment.Shards {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["num_committed_segments", "routing", "num_search_segments", "segments"]) {
                    return .indicesSegmentsShardsSegment(try Elastic.Elasticsearch.IndicesSegmentsShardsSegment.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.IndicesSegmentsShardsSegment.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .indicesSegmentsShardsSegment(let value): try Elastic.Elasticsearch.IndicesSegmentsShardsSegment.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.IndicesSegmentsShardsSegment.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesSegmentsIndexSegment {
    public enum Shards: Hashable, Sendable, JSON.Coded {
        indirect case indicesSegmentsShardsSegment(Elastic.Elasticsearch.IndicesSegmentsShardsSegment)
        indirect case list([Elastic.Elasticsearch.IndicesSegmentsShardsSegment])
        case other(JSON)
    }
}
