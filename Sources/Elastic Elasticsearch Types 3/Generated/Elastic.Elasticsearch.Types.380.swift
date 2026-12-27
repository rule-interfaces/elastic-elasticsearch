public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlShardFailure: Hashable, Sendable, JSON.Coded {
        public var shard: Int64
        public var index: Elastic.Elasticsearch.EsqlEsqlShardFailure.Index
        public var reason: Elastic.Elasticsearch.ErrorCause
        public var node: String?

        public init(shard: Int64, index: Elastic.Elasticsearch.EsqlEsqlShardFailure.Index, reason: Elastic.Elasticsearch.ErrorCause, node: String? = nil) {
            self.shard = shard
            self.index = index
            self.reason = reason
            self.node = node
        }
    }
}

extension Elastic.Elasticsearch.EsqlEsqlShardFailure.Index {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesIndexName(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesIndexName(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.EsqlEsqlShardFailure {
    public enum Index: Hashable, Sendable, JSON.Coded {
        indirect case typesIndexName(String)
        indirect case text(String)
        case other(JSON)
    }
}
