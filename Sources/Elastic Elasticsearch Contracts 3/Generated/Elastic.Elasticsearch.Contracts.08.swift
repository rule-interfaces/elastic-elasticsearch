public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
import JSON

extension ElasticElasticsearchContracts3.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clear: Clear.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts3.Cache.Clear.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts3.Cache.Clear.RequestValues.CallAsFunctionIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.Cache.Clear: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Cache.Clear.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_cache/clear"
        HTTP.Query.form(ElasticElasticsearchContracts3.Cache.Clear.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Cache.Clear.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_cache/clear"
        HTTP.Query.form(ElasticElasticsearchContracts3.Cache.Clear.RequestValues.CallAsFunctionIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Cache.Clear {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Cache.Clear.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fielddata: Bool?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var ignoreUnavailable: Bool?
        public var query: Bool?
        public var request: Bool?

        public init(
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fielddata: Bool? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            query: Bool? = nil,
            request: Bool? = nil
        ) {
            self.index = index
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.fielddata = fielddata
            self.fields = fields
            self.ignoreUnavailable = ignoreUnavailable
            self.query = query
            self.request = request
        }
    }
}

extension ElasticElasticsearchContracts3.Cache.Clear.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fielddata: Bool?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var ignoreUnavailable: Bool?
        public var query: Bool?
        public var request: Bool?

        public init(
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fielddata: Bool? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            query: Bool? = nil,
            request: Bool? = nil
        ) {
            self.index = index
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.fielddata = fielddata
            self.fields = fields
            self.ignoreUnavailable = ignoreUnavailable
            self.query = query
            self.request = request
        }
    }
}
