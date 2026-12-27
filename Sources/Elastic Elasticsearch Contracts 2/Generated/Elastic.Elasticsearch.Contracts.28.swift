import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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
    public struct Doc: Doc.Interface, Sendable {
        public protocol Interface {
            func get(index: String, id: String, _ query: ElasticElasticsearchContracts2.Doc.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.GetGetResult
            func post(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts2.Doc.Request.PostQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase
            func replace(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase
            func delete(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts2.Doc.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase
            func head(index: String, id: String, _ query: ElasticElasticsearchContracts2.Doc.Request.HeadQuery) async throws(Elastic.Elasticsearch.Failure)
            func create(
                index: String,
                _ query: ElasticElasticsearchContracts2.Doc.Request.CreateQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.Doc: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Doc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_data_stream/{}/_stats",
            "_inference/{}/_all",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/_repositories_metering",
            "_nodes/{}/hot_threads",
            "_nodes/{}/stats",
            "_nodes/{}/usage",
            "_nodes/{}/{}",
            "_snapshot/{}/_status",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}",
            "_transform/{}/_preview",
            "_transform/{}/_stats"
        )
        \.index
        "_doc"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Doc.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Doc.Post: HTTP.Operation {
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
        "_doc"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Doc.Request.PostQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts2.Doc.Replace: HTTP.Operation {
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
        "_doc"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts2.Doc.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("_data_stream/{}/_lifecycle", "_data_stream/{}/_options", "_inference/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_doc"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Doc.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        \.index
        "_doc"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Doc.Request.HeadQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Doc.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_doc"
        HTTP.Query.form(ElasticElasticsearchContracts2.Doc.Request.CreateQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts2.Doc {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Doc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var preference: String?
        public var realtime: Bool?
        public var refresh: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_exclude_vectors")
        public var sourceExcludeVectors: Bool?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Doc.Request.GetQuery.VersionType?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceExcludeVectors: Bool? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Doc.Request.GetQuery.VersionType? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceExcludeVectors = sourceExcludeVectors
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts2.Doc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var includeSourceOnError: Bool?
        public var opType: ElasticElasticsearchContracts2.Doc.Request.PostQuery.OpType?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts2.Doc.Request.PostQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Doc.Request.PostQuery.VersionType?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?

        public init(
            ifPrimaryTerm: Int64? = nil,
            ifSeqNo: Int64? = nil,
            includeSourceOnError: Bool? = nil,
            opType: ElasticElasticsearchContracts2.Doc.Request.PostQuery.OpType? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts2.Doc.Request.PostQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            timeout: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Doc.Request.PostQuery.VersionType? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil
        ) {
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.includeSourceOnError = includeSourceOnError
            self.opType = opType
            self.pipeline = pipeline
            self.refresh = refresh
            self.routing = routing
            self.timeout = timeout
            self.version = version
            self.versionType = versionType
            self.waitForActiveShards = waitForActiveShards
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
        }
    }
}

extension ElasticElasticsearchContracts2.Doc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var includeSourceOnError: Bool?
        public var opType: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.OpType?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.VersionType?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?

        public init(
            ifPrimaryTerm: Int64? = nil,
            ifSeqNo: Int64? = nil,
            includeSourceOnError: Bool? = nil,
            opType: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.OpType? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            timeout: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.VersionType? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil
        ) {
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.includeSourceOnError = includeSourceOnError
            self.opType = opType
            self.pipeline = pipeline
            self.refresh = refresh
            self.routing = routing
            self.timeout = timeout
            self.version = version
            self.versionType = versionType
            self.waitForActiveShards = waitForActiveShards
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
        }
    }
}

extension ElasticElasticsearchContracts2.Doc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var refresh: ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.VersionType?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(
            ifPrimaryTerm: Int64? = nil,
            ifSeqNo: Int64? = nil,
            refresh: ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            timeout: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.VersionType? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
        ) {
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.refresh = refresh
            self.routing = routing
            self.timeout = timeout
            self.version = version
            self.versionType = versionType
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts2.Doc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var preference: String?
        public var realtime: Bool?
        public var refresh: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Doc.Request.HeadQuery.VersionType?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Doc.Request.HeadQuery.VersionType? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts2.Doc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var includeSourceOnError: Bool?
        public var opType: ElasticElasticsearchContracts2.Doc.Request.CreateQuery.OpType?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts2.Doc.Request.CreateQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Doc.Request.CreateQuery.VersionType?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?

        public init(
            ifPrimaryTerm: Int64? = nil,
            ifSeqNo: Int64? = nil,
            includeSourceOnError: Bool? = nil,
            opType: ElasticElasticsearchContracts2.Doc.Request.CreateQuery.OpType? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts2.Doc.Request.CreateQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            timeout: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Doc.Request.CreateQuery.VersionType? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil
        ) {
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.includeSourceOnError = includeSourceOnError
            self.opType = opType
            self.pipeline = pipeline
            self.refresh = refresh
            self.routing = routing
            self.timeout = timeout
            self.version = version
            self.versionType = versionType
            self.waitForActiveShards = waitForActiveShards
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
        }
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.GetQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.GetQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.PostQuery.OpType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.PostQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.PostQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.PostQuery {
    public enum OpType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case index
        case create
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.PostQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.PostQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.OpType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery {
    public enum OpType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case index
        case create
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.ReplaceQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.DeleteQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.DeleteQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.DeleteQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.HeadQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.HeadQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.CreateQuery.OpType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.CreateQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.CreateQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Doc.Request.CreateQuery {
    public enum OpType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case index
        case create
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.CreateQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts2.Doc.Request.CreateQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}
