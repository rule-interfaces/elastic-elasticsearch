public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts2.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Async: ElasticElasticsearchContracts2.Query.Async.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlAsyncEsqlResult
            func get(id: String, _ query: ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlAsyncEsqlResult
            func delete(id: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func stop(id: String, _ query: ElasticElasticsearchContracts2.Query.Async.RequestValues.StopQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlAsyncEsqlResult
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Async: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Query.Async.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_query/async"
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Query.Async.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/async"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.Async.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_query/async"
        \.id
    }
}

extension ElasticElasticsearchContracts2.Query.Async.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_query/async"
        \.id
        "stop"
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.Async.RequestValues.StopQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.Async {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Query.Async.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowPartialResults: Bool?
        public var delimiter: String?
        public var dropNullColumns: Bool?
        public var format: ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery.Format?

        public init(
            allowPartialResults: Bool? = nil,
            delimiter: String? = nil,
            dropNullColumns: Bool? = nil,
            format: ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery.Format? = nil
        ) {
            self.allowPartialResults = allowPartialResults
            self.delimiter = delimiter
            self.dropNullColumns = dropNullColumns
            self.format = format
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Async.RequestValues {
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
        public var waitForCompletionTimeout: Elastic.Elasticsearch.Duration?
        public var keepAlive: Elastic.Elasticsearch.Duration?
        public var keepOnCompletion: Bool?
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
            waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil,
            keepAlive: Elastic.Elasticsearch.Duration? = nil,
            keepOnCompletion: Bool? = nil,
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
            self.waitForCompletionTimeout = waitForCompletionTimeout
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Async.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dropNullColumns: Bool?
        public var format: ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery.Format?
        public var keepAlive: String?
        public var waitForCompletionTimeout: String?

        public init(
            dropNullColumns: Bool? = nil,
            format: ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery.Format? = nil,
            keepAlive: String? = nil,
            waitForCompletionTimeout: String? = nil
        ) {
            self.dropNullColumns = dropNullColumns
            self.format = format
            self.keepAlive = keepAlive
            self.waitForCompletionTimeout = waitForCompletionTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Async.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var dropNullColumns: Bool?

        public init(dropNullColumns: Bool? = nil) {
            self.dropNullColumns = dropNullColumns
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery.Format {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery {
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

extension ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery.Format {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery {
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
