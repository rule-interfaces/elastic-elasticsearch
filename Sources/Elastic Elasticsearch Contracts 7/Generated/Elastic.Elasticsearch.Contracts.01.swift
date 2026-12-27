public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SecurityUserProfileWithMetadata
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Activate: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Profile.Activate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/profile/_activate"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Activate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var grantType: ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction.GrantType
        public var accessToken: String?
        public var password: String?
        public var username: String?

        public init(
            grantType: ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction.GrantType,
            accessToken: String? = nil,
            password: String? = nil,
            username: String? = nil
        ) {
            self.grantType = grantType
            self.accessToken = accessToken
            self.password = password
            self.username = username
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction.GrantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "password": .password
            case "access_token": .accessToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "password"
        case .accessToken: "access_token"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case accessToken
        case other(String)
    }
}
