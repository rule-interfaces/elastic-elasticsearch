public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct License: License.Interface, Sendable {
        public protocol Interface {
            var basicStatus: ElasticElasticsearchContracts4.License.BasicStatus { get }
            var trialStatus: ElasticElasticsearchContracts4.License.TrialStatus { get }
            var startBasic: ElasticElasticsearchContracts4.License.StartBasic { get }
            var startTrial: ElasticElasticsearchContracts4.License.StartTrial { get }
            func get(_ query: ElasticElasticsearchContracts4.License.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.Reply.Get
            func create(
                _ query: ElasticElasticsearchContracts4.License.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts4.License.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.Reply.Create
            func replace(
                _ query: ElasticElasticsearchContracts4.License.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts4.License.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.Reply.Replace
            func delete(_ query: ElasticElasticsearchContracts4.License.Request.DeleteQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts4.License: HTTP.Interface {}

extension ElasticElasticsearchContracts4.License.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_license"
        HTTP.Query.form(ElasticElasticsearchContracts4.License.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts4.License.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_license"
        HTTP.Query.form(ElasticElasticsearchContracts4.License.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.License.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts4.License.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_license"
        HTTP.Query.form(ElasticElasticsearchContracts4.License.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.License.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts4.License.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_license"
        HTTP.Query.form(ElasticElasticsearchContracts4.License.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts4.License {
    public enum Request {}
}

extension ElasticElasticsearchContracts4.License.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var acceptEnterprise: Bool?
        public var local: Bool?

        public init(acceptEnterprise: Bool? = nil, local: Bool? = nil) {
            self.acceptEnterprise = acceptEnterprise
            self.local = local
        }
    }
}

extension ElasticElasticsearchContracts4.License.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var acknowledge: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(acknowledge: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.acknowledge = acknowledge
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.License.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var license: Elastic.Elasticsearch.LicenseLicense?
        public var licenses: [Elastic.Elasticsearch.LicenseLicense]?

        public init(license: Elastic.Elasticsearch.LicenseLicense? = nil, licenses: [Elastic.Elasticsearch.LicenseLicense]? = nil) {
            self.license = license
            self.licenses = licenses
        }
    }
}

extension ElasticElasticsearchContracts4.License.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var acknowledge: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(acknowledge: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.acknowledge = acknowledge
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.License.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var license: Elastic.Elasticsearch.LicenseLicense?
        public var licenses: [Elastic.Elasticsearch.LicenseLicense]?

        public init(license: Elastic.Elasticsearch.LicenseLicense? = nil, licenses: [Elastic.Elasticsearch.LicenseLicense]? = nil) {
            self.license = license
            self.licenses = licenses
        }
    }
}

extension ElasticElasticsearchContracts4.License.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.License {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.License.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var license: Elastic.Elasticsearch.LicenseGetLicenseInformation

        public init(license: Elastic.Elasticsearch.LicenseGetLicenseInformation) {
            self.license = license
        }
    }
}

extension ElasticElasticsearchContracts4.License.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var licenseStatus: ElasticElasticsearchContracts4.License.Reply.Create.LicenseStatus
        public var acknowledge: Elastic.Elasticsearch.LicensePostAcknowledgement?

        public init(acknowledged: Bool, licenseStatus: ElasticElasticsearchContracts4.License.Reply.Create.LicenseStatus, acknowledge: Elastic.Elasticsearch.LicensePostAcknowledgement? = nil) {
            self.acknowledged = acknowledged
            self.licenseStatus = licenseStatus
            self.acknowledge = acknowledge
        }
    }
}

extension ElasticElasticsearchContracts4.License.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var licenseStatus: ElasticElasticsearchContracts4.License.Reply.Replace.LicenseStatus
        public var acknowledge: Elastic.Elasticsearch.LicensePostAcknowledgement?

        public init(acknowledged: Bool, licenseStatus: ElasticElasticsearchContracts4.License.Reply.Replace.LicenseStatus, acknowledge: Elastic.Elasticsearch.LicensePostAcknowledgement? = nil) {
            self.acknowledged = acknowledged
            self.licenseStatus = licenseStatus
            self.acknowledge = acknowledge
        }
    }
}

extension ElasticElasticsearchContracts4.License.Reply.Create.LicenseStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "valid": .valid
            case "invalid": .invalid
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .valid: "valid"
        case .invalid: "invalid"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts4.License.Reply.Create {
    public enum LicenseStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case valid
        case invalid
        case expired
        case other(String)
    }
}

extension ElasticElasticsearchContracts4.License.Reply.Replace.LicenseStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "valid": .valid
            case "invalid": .invalid
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .valid: "valid"
        case .invalid: "invalid"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts4.License.Reply.Replace {
    public enum LicenseStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case valid
        case invalid
        case expired
        case other(String)
    }
}
