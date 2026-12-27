import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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
    public struct Source: Source.Interface, Sendable {
        public protocol Interface {
            func get(index: String, id: String, _ query: ElasticElasticsearchContracts2.Source.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func head(index: String, id: String, _ query: ElasticElasticsearchContracts2.Source.Request.HeadQuery) async throws(Elastic.Elasticsearch.Failure)
        }
    }
}

extension ElasticElasticsearchContracts2.Source: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Source.Get: HTTP.Operation {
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
        "_source"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Source.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Source.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        \.index
        "_source"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Source.Request.HeadQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Source {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Source.Request {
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
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Source.Request.GetQuery.VersionType?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Source.Request.GetQuery.VersionType? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts2.Source.Request {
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
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts2.Source.Request.HeadQuery.VersionType?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts2.Source.Request.HeadQuery.VersionType? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts2.Source.Request.GetQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Source.Request.GetQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts2.Source.Request.HeadQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Source.Request.HeadQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}
