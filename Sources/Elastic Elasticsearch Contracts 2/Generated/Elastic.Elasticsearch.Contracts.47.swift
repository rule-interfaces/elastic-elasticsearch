public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var async: ElasticElasticsearchContracts2.Query.Async { get }
            var dataSource: ElasticElasticsearchContracts2.Query.DataSource { get }
            var dataset: ElasticElasticsearchContracts2.Query.Dataset { get }
            var view: ElasticElasticsearchContracts2.Query.View { get }
            var queries: ElasticElasticsearchContracts2.Query.Queries { get }
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlEsqlResult
        }
    }
}

extension ElasticElasticsearchContracts2.Query: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_query"
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Query {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var format: ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery.Format?
        public var delimiter: String?
        public var dropNullColumns: Bool?
        public var allowPartialResults: Bool?

        public init(
            format: ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery.Format? = nil,
            delimiter: String? = nil,
            dropNullColumns: Bool? = nil,
            allowPartialResults: Bool? = nil
        ) {
            self.format = format
            self.delimiter = delimiter
            self.dropNullColumns = dropNullColumns
            self.allowPartialResults = allowPartialResults
        }
    }
}

extension ElasticElasticsearchContracts2.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var columnar: Bool?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var timeZone: String?
        public var locale: String?
        public var params: Elastic.Elasticsearch.EsqlESQLParams?
        public var profile: Bool?
        public var tables: [String: [String: Elastic.Elasticsearch.EsqlTableValuesContainer]]?
        public var includeCcsMetadata: Bool?
        public var includeExecutionMetadata: Bool?
        public var settings: Elastic.Elasticsearch.EsqlEsqlQuerySettings?

        public init(
            query: String,
            columnar: Bool? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            timeZone: String? = nil,
            locale: String? = nil,
            params: Elastic.Elasticsearch.EsqlESQLParams? = nil,
            profile: Bool? = nil,
            tables: [String: [String: Elastic.Elasticsearch.EsqlTableValuesContainer]]? = nil,
            includeCcsMetadata: Bool? = nil,
            includeExecutionMetadata: Bool? = nil,
            settings: Elastic.Elasticsearch.EsqlEsqlQuerySettings? = nil
        ) {
            self.query = query
            self.columnar = columnar
            self.filter = filter
            self.timeZone = timeZone
            self.locale = locale
            self.params = params
            self.profile = profile
            self.tables = tables
            self.includeCcsMetadata = includeCcsMetadata
            self.includeExecutionMetadata = includeExecutionMetadata
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery.Format {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csv
        case json
        case tsv
        case txt
        case yaml
        case cbor
        case smile
        case arrow
    }
}
