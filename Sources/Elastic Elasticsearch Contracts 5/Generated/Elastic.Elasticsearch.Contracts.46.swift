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
public import JSON_Macros

extension ElasticElasticsearchContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mtermvectors: Mtermvectors.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Mtermvectors.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_mtermvectors"
        HTTP.Query.form(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_mtermvectors"
        HTTP.Query.form(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.GetIndex: HTTP.Operation {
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
        "_mtermvectors"
        HTTP.Query.form(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_mtermvectors"
        HTTP.Query.form(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var ids: [String]?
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
        public var versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery2.VersionType?

        public init(
            ids: [String]? = nil,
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
            versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery2.VersionType? = nil
        ) {
            self.ids = ids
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

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsOperation]?
        public var ids: [String]?

        public init(docs: [Elastic.Elasticsearch.MtermvectorsOperation]? = nil, ids: [String]? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var ids: [String]?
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
        public var versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery2.VersionType?

        public init(
            ids: [String]? = nil,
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
            versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery2.VersionType? = nil
        ) {
            self.ids = ids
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

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsOperation]?
        public var ids: [String]?

        public init(docs: [Elastic.Elasticsearch.MtermvectorsOperation]? = nil, ids: [String]? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var ids: [String]?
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
        public var versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndexQuery.VersionType?

        public init(
            ids: [String]? = nil,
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
            versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndexQuery.VersionType? = nil
        ) {
            self.ids = ids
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

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsOperation]?
        public var ids: [String]?

        public init(docs: [Elastic.Elasticsearch.MtermvectorsOperation]? = nil, ids: [String]? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var ids: [String]?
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
        public var versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndexQuery.VersionType?

        public init(
            ids: [String]? = nil,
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
            versionType: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndexQuery.VersionType? = nil
        ) {
            self.ids = ids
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

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsOperation]?
        public var ids: [String]?

        public init(docs: [Elastic.Elasticsearch.MtermvectorsOperation]? = nil, ids: [String]? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Mtermvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]

        public init(docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]

        public init(docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]

        public init(docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]

        public init(docs: [Elastic.Elasticsearch.MtermvectorsTermVectorsResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery2.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery2 {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery2.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery2 {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndexQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndexQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndexQuery.VersionType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndexQuery {
    public enum VersionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
        case externalGte = "external_gte"
    }
}
