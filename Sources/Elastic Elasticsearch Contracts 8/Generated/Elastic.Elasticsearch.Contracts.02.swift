import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
public import JSON_Macros

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Termvectors: Termvectors.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexIdQuery,
                _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.GetIndexId
            func callAsFunction(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexIdQuery,
                _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.CallAsFunctionIndexId
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery2,
                _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.GetIndexQuery
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery2,
                _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.CallAsFunctionIndexQuery
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Termvectors.GetIndexId: HTTP.Operation {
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
        "_termvectors"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexId.self)
    }
}

extension ElasticElasticsearchContracts8.Termvectors.IndexId: HTTP.Operation {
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
        "_termvectors"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexId.self)
    }
}

extension ElasticElasticsearchContracts8.Termvectors.GetIndexQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_termvectors"
        HTTP.Query.form(ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Termvectors.IndexQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_termvectors"
        HTTP.Query.form(ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Termvectors {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var preference: String?
        public var realtime: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var termStatistics: Bool?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexIdQuery.VersionType?

        public init(
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            preference: String? = nil,
            realtime: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            termStatistics: Bool? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexIdQuery.VersionType? = nil
        ) {
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.preference = preference
            self.realtime = realtime
            self.routing = routing
            self.termStatistics = termStatistics
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndexId: Hashable, Sendable, JSON.Coded {
        public var doc: JSON?
        public var filter: Elastic.Elasticsearch.TermvectorsFilter?
        public var perFieldAnalyzer: [String: String]?
        public var fields: [String]?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var termStatistics: Bool?
        public var routing: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexId.VersionType?

        public init(
            doc: JSON? = nil,
            filter: Elastic.Elasticsearch.TermvectorsFilter? = nil,
            perFieldAnalyzer: [String: String]? = nil,
            fields: [String]? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            termStatistics: Bool? = nil,
            routing: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexId.VersionType? = nil
        ) {
            self.doc = doc
            self.filter = filter
            self.perFieldAnalyzer = perFieldAnalyzer
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.termStatistics = termStatistics
            self.routing = routing
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var preference: String?
        public var realtime: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var termStatistics: Bool?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexIdQuery.VersionType?

        public init(
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            preference: String? = nil,
            realtime: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            termStatistics: Bool? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexIdQuery.VersionType? = nil
        ) {
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.preference = preference
            self.realtime = realtime
            self.routing = routing
            self.termStatistics = termStatistics
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndexId: Hashable, Sendable, JSON.Coded {
        public var doc: JSON?
        public var filter: Elastic.Elasticsearch.TermvectorsFilter?
        public var perFieldAnalyzer: [String: String]?
        public var fields: [String]?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var termStatistics: Bool?
        public var routing: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexId.VersionType?

        public init(
            doc: JSON? = nil,
            filter: Elastic.Elasticsearch.TermvectorsFilter? = nil,
            perFieldAnalyzer: [String: String]? = nil,
            fields: [String]? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            termStatistics: Bool? = nil,
            routing: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexId.VersionType? = nil
        ) {
            self.doc = doc
            self.filter = filter
            self.perFieldAnalyzer = perFieldAnalyzer
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.termStatistics = termStatistics
            self.routing = routing
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery2: Hashable, Sendable, Form.Coded {
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var preference: String?
        public var realtime: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var termStatistics: Bool?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery2.VersionType?

        public init(
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            preference: String? = nil,
            realtime: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            termStatistics: Bool? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery2.VersionType? = nil
        ) {
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.preference = preference
            self.realtime = realtime
            self.routing = routing
            self.termStatistics = termStatistics
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndexQuery: Hashable, Sendable, JSON.Coded {
        public var doc: JSON?
        public var filter: Elastic.Elasticsearch.TermvectorsFilter?
        public var perFieldAnalyzer: [String: String]?
        public var fields: [String]?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var termStatistics: Bool?
        public var routing: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery.VersionType?

        public init(
            doc: JSON? = nil,
            filter: Elastic.Elasticsearch.TermvectorsFilter? = nil,
            perFieldAnalyzer: [String: String]? = nil,
            fields: [String]? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            termStatistics: Bool? = nil,
            routing: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery.VersionType? = nil
        ) {
            self.doc = doc
            self.filter = filter
            self.perFieldAnalyzer = perFieldAnalyzer
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.termStatistics = termStatistics
            self.routing = routing
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery2: Hashable, Sendable, Form.Coded {
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var preference: String?
        public var realtime: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var termStatistics: Bool?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery2.VersionType?

        public init(
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            preference: String? = nil,
            realtime: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            termStatistics: Bool? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery2.VersionType? = nil
        ) {
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.preference = preference
            self.realtime = realtime
            self.routing = routing
            self.termStatistics = termStatistics
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, JSON.Coded {
        public var doc: JSON?
        public var filter: Elastic.Elasticsearch.TermvectorsFilter?
        public var perFieldAnalyzer: [String: String]?
        public var fields: [String]?
        public var fieldStatistics: Bool?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var termStatistics: Bool?
        public var routing: String?
        public var version: Int64?
        public var versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery.VersionType?

        public init(
            doc: JSON? = nil,
            filter: Elastic.Elasticsearch.TermvectorsFilter? = nil,
            perFieldAnalyzer: [String: String]? = nil,
            fields: [String]? = nil,
            fieldStatistics: Bool? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            termStatistics: Bool? = nil,
            routing: String? = nil,
            version: Int64? = nil,
            versionType: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery.VersionType? = nil
        ) {
            self.doc = doc
            self.filter = filter
            self.perFieldAnalyzer = perFieldAnalyzer
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.termStatistics = termStatistics
            self.routing = routing
            self.version = version
            self.versionType = versionType
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Termvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndexId: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        @Named("_index")
        public var index: String
        public var took: Int64
        @Named("_version")
        public var version: Int64
        @Named("_id")
        public var id: String?
        public var termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]?

        public init(found: Bool, index: String, took: Int64, version: Int64, id: String? = nil, termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]? = nil) {
            self.found = found
            self.index = index
            self.took = took
            self.version = version
            self.id = id
            self.termVectors = termVectors
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndexId: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        @Named("_index")
        public var index: String
        public var took: Int64
        @Named("_version")
        public var version: Int64
        @Named("_id")
        public var id: String?
        public var termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]?

        public init(found: Bool, index: String, took: Int64, version: Int64, id: String? = nil, termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]? = nil) {
            self.found = found
            self.index = index
            self.took = took
            self.version = version
            self.id = id
            self.termVectors = termVectors
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndexQuery: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        @Named("_index")
        public var index: String
        public var took: Int64
        @Named("_version")
        public var version: Int64
        @Named("_id")
        public var id: String?
        public var termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]?

        public init(found: Bool, index: String, took: Int64, version: Int64, id: String? = nil, termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]? = nil) {
            self.found = found
            self.index = index
            self.took = took
            self.version = version
            self.id = id
            self.termVectors = termVectors
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        @Named("_index")
        public var index: String
        public var took: Int64
        @Named("_version")
        public var version: Int64
        @Named("_id")
        public var id: String?
        public var termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]?

        public init(found: Bool, index: String, took: Int64, version: Int64, id: String? = nil, termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]? = nil) {
            self.found = found
            self.index = index
            self.took = took
            self.version = version
            self.id = id
            self.termVectors = termVectors
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexIdQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexIdQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexId.VersionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "external": .external
            case "external_gte": .externalGte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .external: "external"
        case .externalGte: "external_gte"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexId {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexIdQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexIdQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexId.VersionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "external": .external
            case "external_gte": .externalGte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .external: "external"
        case .externalGte: "external_gte"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexId {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery2.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery2 {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery.VersionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "external": .external
            case "external_gte": .externalGte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .external: "external"
        case .externalGte: "external_gte"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery2.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery2 {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery.VersionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "external": .external
            case "external_gte": .externalGte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .external: "external"
        case .externalGte: "external_gte"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}
