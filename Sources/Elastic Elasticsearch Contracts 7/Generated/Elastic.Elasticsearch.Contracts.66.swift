public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sql: Sql.Interface, Sendable {
        public protocol Interface {
            var close: ElasticElasticsearchContracts7.Sql.Close { get }
            var async: ElasticElasticsearchContracts7.Sql.Async { get }
            var translate: ElasticElasticsearchContracts7.Sql.Translate { get }
            func get(
                _ query: ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts7.Sql.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Reply.Get
            func callAsFunction(
                _ query: ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Sql: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Sql.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_sql"
        HTTP.Query.form(ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Sql.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts7.Sql.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_sql"
        HTTP.Query.form(ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Sql {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Sql.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery.Format?

        public init(format: ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var allowPartialSearchResults: Bool?
        public var catalog: String?
        public var columnar: Bool?
        public var cursor: String?
        public var fetchSize: Int64?
        public var fieldMultiValueLeniency: Bool?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var indexUsingFrozen: Bool?
        public var keepAlive: Elastic.Elasticsearch.Duration?
        public var keepOnCompletion: Bool?
        public var pageTimeout: Elastic.Elasticsearch.Duration?
        public var params: [JSON]?
        public var query: String?
        public var requestTimeout: Elastic.Elasticsearch.Duration?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var timeZone: String?
        public var waitForCompletionTimeout: Elastic.Elasticsearch.Duration?

        public init(
            allowPartialSearchResults: Bool? = nil,
            catalog: String? = nil,
            columnar: Bool? = nil,
            cursor: String? = nil,
            fetchSize: Int64? = nil,
            fieldMultiValueLeniency: Bool? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            indexUsingFrozen: Bool? = nil,
            keepAlive: Elastic.Elasticsearch.Duration? = nil,
            keepOnCompletion: Bool? = nil,
            pageTimeout: Elastic.Elasticsearch.Duration? = nil,
            params: [JSON]? = nil,
            query: String? = nil,
            requestTimeout: Elastic.Elasticsearch.Duration? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            timeZone: String? = nil,
            waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.allowPartialSearchResults = allowPartialSearchResults
            self.catalog = catalog
            self.columnar = columnar
            self.cursor = cursor
            self.fetchSize = fetchSize
            self.fieldMultiValueLeniency = fieldMultiValueLeniency
            self.filter = filter
            self.indexUsingFrozen = indexUsingFrozen
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.pageTimeout = pageTimeout
            self.params = params
            self.query = query
            self.requestTimeout = requestTimeout
            self.runtimeMappings = runtimeMappings
            self.timeZone = timeZone
            self.waitForCompletionTimeout = waitForCompletionTimeout
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var format: ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery.Format?

        public init(format: ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var allowPartialSearchResults: Bool?
        public var catalog: String?
        public var columnar: Bool?
        public var cursor: String?
        public var fetchSize: Int64?
        public var fieldMultiValueLeniency: Bool?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var indexUsingFrozen: Bool?
        public var keepAlive: Elastic.Elasticsearch.Duration?
        public var keepOnCompletion: Bool?
        public var pageTimeout: Elastic.Elasticsearch.Duration?
        public var params: [JSON]?
        public var query: String?
        public var requestTimeout: Elastic.Elasticsearch.Duration?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var timeZone: String?
        public var waitForCompletionTimeout: Elastic.Elasticsearch.Duration?

        public init(
            allowPartialSearchResults: Bool? = nil,
            catalog: String? = nil,
            columnar: Bool? = nil,
            cursor: String? = nil,
            fetchSize: Int64? = nil,
            fieldMultiValueLeniency: Bool? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            indexUsingFrozen: Bool? = nil,
            keepAlive: Elastic.Elasticsearch.Duration? = nil,
            keepOnCompletion: Bool? = nil,
            pageTimeout: Elastic.Elasticsearch.Duration? = nil,
            params: [JSON]? = nil,
            query: String? = nil,
            requestTimeout: Elastic.Elasticsearch.Duration? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            timeZone: String? = nil,
            waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.allowPartialSearchResults = allowPartialSearchResults
            self.catalog = catalog
            self.columnar = columnar
            self.cursor = cursor
            self.fetchSize = fetchSize
            self.fieldMultiValueLeniency = fieldMultiValueLeniency
            self.filter = filter
            self.indexUsingFrozen = indexUsingFrozen
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.pageTimeout = pageTimeout
            self.params = params
            self.query = query
            self.requestTimeout = requestTimeout
            self.runtimeMappings = runtimeMappings
            self.timeZone = timeZone
            self.waitForCompletionTimeout = waitForCompletionTimeout
        }
    }
}

extension ElasticElasticsearchContracts7.Sql {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Sql.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var rows: [[JSON]]
        public var columns: [Elastic.Elasticsearch.SqlColumn]?
        public var cursor: String?
        public var id: String?
        public var isRunning: Bool?
        public var isPartial: Bool?

        public init(rows: [[JSON]], columns: [Elastic.Elasticsearch.SqlColumn]? = nil, cursor: String? = nil, id: String? = nil, isRunning: Bool? = nil, isPartial: Bool? = nil) {
            self.rows = rows
            self.columns = columns
            self.cursor = cursor
            self.id = id
            self.isRunning = isRunning
            self.isPartial = isPartial
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var rows: [[JSON]]
        public var columns: [Elastic.Elasticsearch.SqlColumn]?
        public var cursor: String?
        public var id: String?
        public var isRunning: Bool?
        public var isPartial: Bool?

        public init(rows: [[JSON]], columns: [Elastic.Elasticsearch.SqlColumn]? = nil, cursor: String? = nil, id: String? = nil, isRunning: Bool? = nil, isPartial: Bool? = nil) {
            self.rows = rows
            self.columns = columns
            self.cursor = cursor
            self.id = id
            self.isRunning = isRunning
            self.isPartial = isPartial
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery.Format {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csv
        case json
        case tsv
        case txt
        case yaml
        case cbor
        case smile
    }
}

extension ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery.Format {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csv
        case json
        case tsv
        case txt
        case yaml
        case cbor
        case smile
    }
}
