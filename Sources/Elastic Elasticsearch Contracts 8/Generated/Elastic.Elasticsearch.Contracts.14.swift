import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func update(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts8.Update.Request.UpdateQuery,
                _ request: ElasticElasticsearchContracts8.Update.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.UpdateUpdateWriteResponseBase
        }
    }
}

extension ElasticElasticsearchContracts8.Update: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Update.Update: HTTP.Operation {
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
        "_update"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts8.Update.Request.UpdateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Update.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts8.Update {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Update.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var includeSourceOnError: Bool?
        public var lang: String?
        public var refresh: ElasticElasticsearchContracts8.Update.Request.UpdateQuery.Refresh?
        public var requireAlias: Bool?
        public var retryOnConflict: Int64?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?

        public init(
            ifPrimaryTerm: Int64? = nil,
            ifSeqNo: Int64? = nil,
            includeSourceOnError: Bool? = nil,
            lang: String? = nil,
            refresh: ElasticElasticsearchContracts8.Update.Request.UpdateQuery.Refresh? = nil,
            requireAlias: Bool? = nil,
            retryOnConflict: Int64? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil
        ) {
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.includeSourceOnError = includeSourceOnError
            self.lang = lang
            self.refresh = refresh
            self.requireAlias = requireAlias
            self.retryOnConflict = retryOnConflict
            self.routing = routing
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
        }
    }
}

extension ElasticElasticsearchContracts8.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var detectNoop: Bool?
        public var doc: JSON?
        public var docAsUpsert: Bool?
        public var script: Elastic.Elasticsearch.Script?
        public var scriptedUpsert: Bool?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var upsert: JSON?

        public init(
            detectNoop: Bool? = nil,
            doc: JSON? = nil,
            docAsUpsert: Bool? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            scriptedUpsert: Bool? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            upsert: JSON? = nil
        ) {
            self.detectNoop = detectNoop
            self.doc = doc
            self.docAsUpsert = docAsUpsert
            self.script = script
            self.scriptedUpsert = scriptedUpsert
            self.source = source
            self.upsert = upsert
        }
    }
}

extension ElasticElasticsearchContracts8.Update.Request.UpdateQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.Update.Request.UpdateQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
