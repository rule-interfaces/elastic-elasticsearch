public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataStream: DataStream.Interface, Sendable {
        public protocol Interface {
            var stats: ElasticElasticsearchContracts3.DataStream.Stats { get }
            var lifecycle: ElasticElasticsearchContracts3.DataStream.Lifecycle { get }
            var options: ElasticElasticsearchContracts3.DataStream.Options { get }
            var mappings: ElasticElasticsearchContracts3.DataStream.Mappings { get }
            var settings: ElasticElasticsearchContracts3.DataStream.Settings { get }
            var migrate: ElasticElasticsearchContracts3.DataStream.Migrate { get }
            var modify: ElasticElasticsearchContracts3.DataStream.Modify { get }
            var promote: ElasticElasticsearchContracts3.DataStream.Promote { get }
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Reply.GetName
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Request.ReplaceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts3.DataStream.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_data_stream/_stats")
        "_data_stream"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_data_stream"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Request.ReplaceQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_data_stream"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_data_stream"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.DataStream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var includeDefaults: Bool?
        public var masterTimeout: String?
        public var verbose: Bool?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, includeDefaults: Bool? = nil, masterTimeout: String? = nil, verbose: Bool? = nil) {
            self.expandWildcards = expandWildcards
            self.includeDefaults = includeDefaults
            self.masterTimeout = masterTimeout
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?

        public init(masterTimeout: String? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil) {
            self.masterTimeout = masterTimeout
            self.expandWildcards = expandWildcards
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var includeDefaults: Bool?
        public var masterTimeout: String?
        public var verbose: Bool?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, includeDefaults: Bool? = nil, masterTimeout: String? = nil, verbose: Bool? = nil) {
            self.expandWildcards = expandWildcards
            self.includeDefaults = includeDefaults
            self.masterTimeout = masterTimeout
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.DataStream.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesDataStream]

        public init(dataStreams: [Elastic.Elasticsearch.IndicesDataStream]) {
            self.dataStreams = dataStreams
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesDataStream]

        public init(dataStreams: [Elastic.Elasticsearch.IndicesDataStream]) {
            self.dataStreams = dataStreams
        }
    }
}
