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

extension ElasticElasticsearchContracts3.Mapping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Field: Field.Interface, Sendable {
        public protocol Interface {
            func get(
                fields: String,
                _ query: ElasticElasticsearchContracts3.Mapping.Field.Request.GetFieldsQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetFieldMappingTypeFieldMappings]
            func get(
                index: String,
                fields: String,
                _ query: ElasticElasticsearchContracts3.Mapping.Field.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetFieldMappingTypeFieldMappings]
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Field: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Mapping.Field.GetFields: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_mapping/field"
        \.fields
        HTTP.Query.form(ElasticElasticsearchContracts3.Mapping.Field.Request.GetFieldsQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Mapping.Field.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_snapshot/{}/{}/_status")
        \.index
        "_mapping/field"
        \.fields
        HTTP.Query.form(ElasticElasticsearchContracts3.Mapping.Field.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Mapping.Field {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Mapping.Field.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFieldsQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, includeDefaults: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Field.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, includeDefaults: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
        }
    }
}
