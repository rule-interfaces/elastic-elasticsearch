public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Xpack: Xpack.Interface, Sendable {
        public protocol Interface {
            var usage: ElasticElasticsearchContracts8.Xpack.Usage { get }
            func get(_ query: ElasticElasticsearchContracts8.Xpack.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Xpack.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts8.Xpack: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Xpack.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_xpack"
        HTTP.Query.form(ElasticElasticsearchContracts8.Xpack.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Xpack {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Xpack.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var categories: [ElasticElasticsearchContracts8.Xpack.Request.GetQuery.Categories]?
        public var acceptEnterprise: Bool?
        public var human: Bool?

        public init(categories: [ElasticElasticsearchContracts8.Xpack.Request.GetQuery.Categories]? = nil, acceptEnterprise: Bool? = nil, human: Bool? = nil) {
            self.categories = categories
            self.acceptEnterprise = acceptEnterprise
            self.human = human
        }
    }
}

extension ElasticElasticsearchContracts8.Xpack {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Xpack.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var build: Elastic.Elasticsearch.XpackInfoBuildInformation
        public var features: Elastic.Elasticsearch.XpackInfoFeatures
        public var license: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation
        public var tagline: String

        @inline(never)
        public init(
            build: Elastic.Elasticsearch.XpackInfoBuildInformation,
            features: Elastic.Elasticsearch.XpackInfoFeatures,
            license: Elastic.Elasticsearch.XpackInfoMinimalLicenseInformation,
            tagline: String
        ) {
            self.build = build
            self.features = features
            self.license = license
            self.tagline = tagline
        }
    }
}

extension ElasticElasticsearchContracts8.Xpack.Request.GetQuery.Categories {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.Xpack.Request.GetQuery {
    public enum Categories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case build
        case features
        case license
    }
}
