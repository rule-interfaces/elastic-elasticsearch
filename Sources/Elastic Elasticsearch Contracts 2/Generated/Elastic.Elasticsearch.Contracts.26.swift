public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase
            func put(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts2.Create.RequestValues.PutQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.Create: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Create.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "_create_from/{}/{}",
            "_delete_by_query/{}/_rethrottle",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/reload_secure_settings",
            "_query_rules/{}/_test",
            "_reindex/{}/_cancel",
            "_reindex/{}/_rethrottle",
            "_scripts/{}/{}",
            "_snapshot/{}/_analyze",
            "_snapshot/{}/_cleanup",
            "_snapshot/{}/_verify",
            "_snapshot/{}/_verify_integrity",
            "_snapshot/{}/{}",
            "_streams/{}/_disable",
            "_streams/{}/_enable",
            "_tasks/{}/_cancel",
            "_transform/{}/_preview",
            "_transform/{}/_reset",
            "_transform/{}/_schedule_now",
            "_transform/{}/_start",
            "_transform/{}/_stop",
            "_transform/{}/_update",
            "_update_by_query/{}/_rethrottle"
        )
        \.index
        "_create"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts2.Create.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "_connector/{}/_api_key_id",
            "_connector/{}/_check_in",
            "_connector/{}/_configuration",
            "_connector/{}/_error",
            "_connector/{}/_features",
            "_connector/{}/_filtering",
            "_connector/{}/_index_name",
            "_connector/{}/_name",
            "_connector/{}/_native",
            "_connector/{}/_pipeline",
            "_connector/{}/_scheduling",
            "_connector/{}/_service_type",
            "_connector/{}/_status",
            "_create_from/{}/{}",
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_inference/{}/_update",
            "_inference/{}/{}",
            "_scripts/{}/{}",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}"
        )
        \.index
        "_create"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Create.RequestValues.PutQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts2.Create {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Create.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var includeSourceOnError: Bool?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery.Refresh?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery.VersionType?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(
            includeSourceOnError: Bool? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery.Refresh? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            timeout: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery.VersionType? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
        ) {
            self.includeSourceOnError = includeSourceOnError
            self.pipeline = pipeline
            self.refresh = refresh
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
            self.routing = routing
            self.timeout = timeout
            self.version = version
            self.versionType = versionType
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts2.Create.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var includeSourceOnError: Bool?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts2.Create.RequestValues.PutQuery.Refresh?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Create.RequestValues.PutQuery.VersionType?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(
            includeSourceOnError: Bool? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts2.Create.RequestValues.PutQuery.Refresh? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            timeout: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Create.RequestValues.PutQuery.VersionType? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
        ) {
            self.includeSourceOnError = includeSourceOnError
            self.pipeline = pipeline
            self.refresh = refresh
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
            self.routing = routing
            self.timeout = timeout
            self.version = version
            self.versionType = versionType
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.PutQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.PutQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.PutQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts2.Create.RequestValues.PutQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}
