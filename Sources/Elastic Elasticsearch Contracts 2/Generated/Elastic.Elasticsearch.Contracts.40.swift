public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts2.Eql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var status: ElasticElasticsearchContracts2.Eql.Search.Status { get }
            func get(
                id: String,
                _ query: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EqlEqlSearchResponseBase
            func delete(id: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EqlEqlSearchResponseBase
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EqlEqlSearchResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Eql.Search.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_eql/search"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIdQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_eql/search"
        \.id
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_eql/search"
        HTTP.Query.form(ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_eql/search"
        HTTP.Query.form(ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var keepAlive: String?
        public var waitForCompletionTimeout: String?

        public init(keepAlive: String? = nil, waitForCompletionTimeout: String? = nil) {
            self.keepAlive = keepAlive
            self.waitForCompletionTimeout = waitForCompletionTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allowPartialSearchResults: Bool?
        public var allowPartialSequenceResults: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ccsMinimizeRoundtrips: Bool?
        public var ignoreUnavailable: Bool?
        public var keepAlive: String?
        public var keepOnCompletion: Bool?
        public var waitForCompletionTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            allowPartialSequenceResults: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            keepAlive: String? = nil,
            keepOnCompletion: Bool? = nil,
            waitForCompletionTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.allowPartialSearchResults = allowPartialSearchResults
            self.allowPartialSequenceResults = allowPartialSequenceResults
            self.expandWildcards = expandWildcards
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.ignoreUnavailable = ignoreUnavailable
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.waitForCompletionTimeout = waitForCompletionTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var caseSensitive: Bool?
        public var eventCategoryField: String?
        public var tiebreakerField: String?
        public var timestampField: String?
        public var fetchSize: Int64?
        public var filter: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.Filter?
        public var keepAlive: Elastic.Elasticsearch.Duration?
        public var keepOnCompletion: Bool?
        public var waitForCompletionTimeout: Elastic.Elasticsearch.Duration?
        public var allowPartialSearchResults: Bool?
        public var allowPartialSequenceResults: Bool?
        public var size: Int64?
        public var fields: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.Fields?
        public var resultPosition: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.ResultPosition?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var maxSamplesPerKey: Int64?

        public init(
            query: String,
            caseSensitive: Bool? = nil,
            eventCategoryField: String? = nil,
            tiebreakerField: String? = nil,
            timestampField: String? = nil,
            fetchSize: Int64? = nil,
            filter: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.Filter? = nil,
            keepAlive: Elastic.Elasticsearch.Duration? = nil,
            keepOnCompletion: Bool? = nil,
            waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil,
            allowPartialSearchResults: Bool? = nil,
            allowPartialSequenceResults: Bool? = nil,
            size: Int64? = nil,
            fields: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.Fields? = nil,
            resultPosition: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.ResultPosition? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            maxSamplesPerKey: Int64? = nil
        ) {
            self.query = query
            self.caseSensitive = caseSensitive
            self.eventCategoryField = eventCategoryField
            self.tiebreakerField = tiebreakerField
            self.timestampField = timestampField
            self.fetchSize = fetchSize
            self.filter = filter
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.waitForCompletionTimeout = waitForCompletionTimeout
            self.allowPartialSearchResults = allowPartialSearchResults
            self.allowPartialSequenceResults = allowPartialSequenceResults
            self.size = size
            self.fields = fields
            self.resultPosition = resultPosition
            self.runtimeMappings = runtimeMappings
            self.maxSamplesPerKey = maxSamplesPerKey
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allowPartialSearchResults: Bool?
        public var allowPartialSequenceResults: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ccsMinimizeRoundtrips: Bool?
        public var ignoreUnavailable: Bool?
        public var keepAlive: String?
        public var keepOnCompletion: Bool?
        public var waitForCompletionTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            allowPartialSearchResults: Bool? = nil,
            allowPartialSequenceResults: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ccsMinimizeRoundtrips: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            keepAlive: String? = nil,
            keepOnCompletion: Bool? = nil,
            waitForCompletionTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.allowPartialSearchResults = allowPartialSearchResults
            self.allowPartialSequenceResults = allowPartialSequenceResults
            self.expandWildcards = expandWildcards
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.ignoreUnavailable = ignoreUnavailable
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.waitForCompletionTimeout = waitForCompletionTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var caseSensitive: Bool?
        public var eventCategoryField: String?
        public var tiebreakerField: String?
        public var timestampField: String?
        public var fetchSize: Int64?
        public var filter: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.Filter?
        public var keepAlive: Elastic.Elasticsearch.Duration?
        public var keepOnCompletion: Bool?
        public var waitForCompletionTimeout: Elastic.Elasticsearch.Duration?
        public var allowPartialSearchResults: Bool?
        public var allowPartialSequenceResults: Bool?
        public var size: Int64?
        public var fields: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.Fields?
        public var resultPosition: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.ResultPosition?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var maxSamplesPerKey: Int64?

        public init(
            query: String,
            caseSensitive: Bool? = nil,
            eventCategoryField: String? = nil,
            tiebreakerField: String? = nil,
            timestampField: String? = nil,
            fetchSize: Int64? = nil,
            filter: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.Filter? = nil,
            keepAlive: Elastic.Elasticsearch.Duration? = nil,
            keepOnCompletion: Bool? = nil,
            waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil,
            allowPartialSearchResults: Bool? = nil,
            allowPartialSequenceResults: Bool? = nil,
            size: Int64? = nil,
            fields: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.Fields? = nil,
            resultPosition: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.ResultPosition? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            maxSamplesPerKey: Int64? = nil
        ) {
            self.query = query
            self.caseSensitive = caseSensitive
            self.eventCategoryField = eventCategoryField
            self.tiebreakerField = tiebreakerField
            self.timestampField = timestampField
            self.fetchSize = fetchSize
            self.filter = filter
            self.keepAlive = keepAlive
            self.keepOnCompletion = keepOnCompletion
            self.waitForCompletionTimeout = waitForCompletionTimeout
            self.allowPartialSearchResults = allowPartialSearchResults
            self.allowPartialSequenceResults = allowPartialSequenceResults
            self.size = size
            self.fields = fields
            self.resultPosition = resultPosition
            self.runtimeMappings = runtimeMappings
            self.maxSamplesPerKey = maxSamplesPerKey
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.Filter {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .queryDslQueryContainer(try Elastic.Elasticsearch.QueryDslQueryContainer.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryDslQueryContainer(let value): try Elastic.Elasticsearch.QueryDslQueryContainer.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.Fields {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject || json.isString { return .any(try Elastic.Elasticsearch.QueryDslFieldAndFormat.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslFieldAndFormat.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.QueryDslFieldAndFormat.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslFieldAndFormat.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex.ResultPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tail": .tail
            case "head": .head
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tail: "tail"
        case .head: "head"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex {
    public enum Fields: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.QueryDslFieldAndFormat)
        indirect case list([Elastic.Elasticsearch.QueryDslFieldAndFormat])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex {
    public enum ResultPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tail
        case head
        case other(String)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.Filter {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .queryDslQueryContainer(try Elastic.Elasticsearch.QueryDslQueryContainer.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryDslQueryContainer(let value): try Elastic.Elasticsearch.QueryDslQueryContainer.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.Fields {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject || json.isString { return .any(try Elastic.Elasticsearch.QueryDslFieldAndFormat.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslFieldAndFormat.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.QueryDslFieldAndFormat.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslFieldAndFormat.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction.ResultPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tail": .tail
            case "head": .head
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tail: "tail"
        case .head: "head"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction {
    public enum Fields: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.QueryDslFieldAndFormat)
        indirect case list([Elastic.Elasticsearch.QueryDslFieldAndFormat])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction {
    public enum ResultPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tail
        case head
        case other(String)
    }
}
