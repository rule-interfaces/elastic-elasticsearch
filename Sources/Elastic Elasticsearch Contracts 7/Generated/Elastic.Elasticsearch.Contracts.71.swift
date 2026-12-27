public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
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
    public struct Synonyms: Synonyms.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: ElasticElasticsearchContracts7.Synonyms.Request.GetIdQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Synonyms.Reply.GetId
            func replace(
                id: String,
                _ query: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceIdQuery,
                _ request: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Synonyms.Reply.ReplaceId
            func delete(id: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(setId: String, ruleId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SynonymsSynonymRuleRead
            func replace(
                setId: String,
                ruleId: String,
                _ query: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceSetIdQuery,
                _ request: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceSetId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SynonymsSynonymsUpdateResult
            func delete(
                setId: String,
                ruleId: String,
                _ query: ElasticElasticsearchContracts7.Synonyms.Request.DeleteSetIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SynonymsSynonymsUpdateResult
            func get(_ query: ElasticElasticsearchContracts7.Synonyms.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Synonyms.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Synonyms.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_synonyms"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts7.Synonyms.Request.GetIdQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Synonyms.ReplaceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_synonyms"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts7.Synonyms.Request.ReplaceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId.self)
    }
}

extension ElasticElasticsearchContracts7.Synonyms.DeleteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_synonyms"
        \.id
    }
}

extension ElasticElasticsearchContracts7.Synonyms.GetSetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_synonyms"
        \.setId
        \.ruleId
    }
}

extension ElasticElasticsearchContracts7.Synonyms.ReplaceSetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_synonyms"
        \.setId
        \.ruleId
        HTTP.Query.form(ElasticElasticsearchContracts7.Synonyms.Request.ReplaceSetIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Synonyms.Request.ReplaceSetId.self)
    }
}

extension ElasticElasticsearchContracts7.Synonyms.DeleteSetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_synonyms"
        \.setId
        \.ruleId
        HTTP.Query.form(ElasticElasticsearchContracts7.Synonyms.Request.DeleteSetIdQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Synonyms.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_synonyms"
        HTTP.Query.form(ElasticElasticsearchContracts7.Synonyms.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Synonyms {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Synonyms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?
        public var searchAfter: String?

        public init(from: Int64? = nil, size: Int64? = nil, searchAfter: String? = nil) {
            self.from = from
            self.size = size
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceIdQuery: Hashable, Sendable, Form.Coded {
        public var refresh: Bool?
        public var append: Bool?

        public init(refresh: Bool? = nil, append: Bool? = nil) {
            self.refresh = refresh
            self.append = append
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceId: Hashable, Sendable, JSON.Coded {
        public var synonymsSet: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId.SynonymsSet

        public init(synonymsSet: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId.SynonymsSet) {
            self.synonymsSet = synonymsSet
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceSetIdQuery: Hashable, Sendable, Form.Coded {
        public var refresh: Bool?

        public init(refresh: Bool? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceSetId: Hashable, Sendable, JSON.Coded {
        public var synonyms: String

        public init(synonyms: String) {
            self.synonyms = synonyms
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteSetIdQuery: Hashable, Sendable, Form.Coded {
        public var refresh: Bool?

        public init(refresh: Bool? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Synonyms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var synonymsSet: [Elastic.Elasticsearch.SynonymsSynonymRuleRead]

        public init(count: Int64, synonymsSet: [Elastic.Elasticsearch.SynonymsSynonymRuleRead]) {
            self.count = count
            self.synonymsSet = synonymsSet
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceId: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts7.Synonyms.Reply.ReplaceId.Result
        public var reloadAnalyzersDetails: Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadResult?

        public init(result: ElasticElasticsearchContracts7.Synonyms.Reply.ReplaceId.Result, reloadAnalyzersDetails: Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadResult? = nil) {
            self.result = result
            self.reloadAnalyzersDetails = reloadAnalyzersDetails
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Elastic.Elasticsearch.SynonymsGetSynonymsSetsSynonymsSetItem]

        public init(count: Int64, results: [Elastic.Elasticsearch.SynonymsGetSynonymsSetsSynonymsSetItem]) {
            self.count = count
            self.results = results
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId.SynonymsSet {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["synonyms"]) { return .synonymsSynonymRule(try Elastic.Elasticsearch.SynonymsSynonymRule.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SynonymsSynonymRule.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .synonymsSynonymRule(let value): try Elastic.Elasticsearch.SynonymsSynonymRule.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SynonymsSynonymRule.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId {
    public enum SynonymsSet: Hashable, Sendable, JSON.Coded {
        indirect case synonymsSynonymRule(Elastic.Elasticsearch.SynonymsSynonymRule)
        indirect case list([Elastic.Elasticsearch.SynonymsSynonymRule])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Reply.ReplaceId.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "not_found": .notFound
            case "noop": .noop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .notFound: "not_found"
        case .noop: "noop"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts7.Synonyms.Reply.ReplaceId {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
