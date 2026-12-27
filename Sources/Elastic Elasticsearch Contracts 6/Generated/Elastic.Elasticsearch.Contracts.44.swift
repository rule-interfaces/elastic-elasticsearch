public import Elastic_Elasticsearch_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.SearchableSnapshots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Reply.GetQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Reply.GetIndex
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_searchable_snapshots/stats"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/stats", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_searchable_snapshots/stats"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var level: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery.Level?

        public init(level: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery.Level? = nil) {
            self.level = level
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var level: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery.Level?

        public init(level: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery.Level? = nil) {
            self.level = level
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var stats: JSON
        public var total: JSON

        public init(stats: JSON, total: JSON) {
            self.stats = stats
            self.total = total
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var stats: JSON
        public var total: JSON

        public init(stats: JSON, total: JSON) {
            self.stats = stats
            self.total = total
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}
