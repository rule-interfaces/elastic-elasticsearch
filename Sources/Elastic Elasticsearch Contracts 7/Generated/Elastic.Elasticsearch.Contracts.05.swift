public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts7.Security.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suggest: Suggest.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.Suggest.Reply.Get
            func callAsFunction(
                _ query: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.Suggest.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/profile/_suggest"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/profile/_suggest"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.GetQuery.Data?

        public init(data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.GetQuery.Data? = nil) {
            self.data = data
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var size: Int64?
        public var data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.Get.Data?
        public var hint: Elastic.Elasticsearch.SecuritySuggestUserProfilesHint?

        public init(
            name: String? = nil,
            size: Int64? = nil,
            data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.Get.Data? = nil,
            hint: Elastic.Elasticsearch.SecuritySuggestUserProfilesHint? = nil
        ) {
            self.name = name
            self.size = size
            self.data = data
            self.hint = hint
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunctionQuery.Data?

        public init(data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunctionQuery.Data? = nil) {
            self.data = data
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var size: Int64?
        public var data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunction.Data?
        public var hint: Elastic.Elasticsearch.SecuritySuggestUserProfilesHint?

        public init(
            name: String? = nil,
            size: Int64? = nil,
            data: ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunction.Data? = nil,
            hint: Elastic.Elasticsearch.SecuritySuggestUserProfilesHint? = nil
        ) {
            self.name = name
            self.size = size
            self.data = data
            self.hint = hint
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var total: Elastic.Elasticsearch.SecuritySuggestUserProfilesTotalUserProfiles
        public var took: Int64
        public var profiles: [Elastic.Elasticsearch.SecurityUserProfile]

        public init(total: Elastic.Elasticsearch.SecuritySuggestUserProfilesTotalUserProfiles, took: Int64, profiles: [Elastic.Elasticsearch.SecurityUserProfile]) {
            self.total = total
            self.took = took
            self.profiles = profiles
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var total: Elastic.Elasticsearch.SecuritySuggestUserProfilesTotalUserProfiles
        public var took: Int64
        public var profiles: [Elastic.Elasticsearch.SecurityUserProfile]

        public init(total: Elastic.Elasticsearch.SecuritySuggestUserProfilesTotalUserProfiles, took: Int64, profiles: [Elastic.Elasticsearch.SecurityUserProfile]) {
            self.total = total
            self.took = took
            self.profiles = profiles
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.GetQuery.Data {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.GetQuery {
    public indirect enum Data: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.Get.Data {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.Get {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunctionQuery.Data {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunctionQuery {
    public indirect enum Data: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunction.Data {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Suggest.RequestValues.CallAsFunction {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
