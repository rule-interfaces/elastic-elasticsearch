public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HealthReport: HealthReport.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts2.HealthReport.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.HealthReport.Reply.GetQuery
            func get(
                feature: String,
                _ query: ElasticElasticsearchContracts2.HealthReport.Request.GetFeatureQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.HealthReport.Reply.GetFeature
        }
    }
}

extension ElasticElasticsearchContracts2.HealthReport: HTTP.Interface {}

extension ElasticElasticsearchContracts2.HealthReport.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_health_report"
        HTTP.Query.form(ElasticElasticsearchContracts2.HealthReport.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.HealthReport.GetFeature: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_health_report"
        \.feature
        HTTP.Query.form(ElasticElasticsearchContracts2.HealthReport.Request.GetFeatureQuery.self)
    }
}

extension ElasticElasticsearchContracts2.HealthReport {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.HealthReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?
        public var verbose: Bool?
        public var size: Int64?

        public init(timeout: String? = nil, verbose: Bool? = nil, size: Int64? = nil) {
            self.timeout = timeout
            self.verbose = verbose
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts2.HealthReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFeatureQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?
        public var verbose: Bool?
        public var size: Int64?

        public init(timeout: String? = nil, verbose: Bool? = nil, size: Int64? = nil) {
            self.timeout = timeout
            self.verbose = verbose
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts2.HealthReport {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.HealthReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var indicators: Elastic.Elasticsearch.HealthReportIndicators
        public var status: ElasticElasticsearchContracts2.HealthReport.Reply.GetQuery.Status?

        @inline(never)
        public init(clusterName: String, indicators: Elastic.Elasticsearch.HealthReportIndicators, status: ElasticElasticsearchContracts2.HealthReport.Reply.GetQuery.Status? = nil) {
            self.clusterName = clusterName
            self.indicators = indicators
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts2.HealthReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeature: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var indicators: Elastic.Elasticsearch.HealthReportIndicators
        public var status: ElasticElasticsearchContracts2.HealthReport.Reply.GetFeature.Status?

        @inline(never)
        public init(clusterName: String, indicators: Elastic.Elasticsearch.HealthReportIndicators, status: ElasticElasticsearchContracts2.HealthReport.Reply.GetFeature.Status? = nil) {
            self.clusterName = clusterName
            self.indicators = indicators
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts2.HealthReport.Reply.GetQuery.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "yellow": .yellow
            case "red": .red
            case "unknown": .unknown
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .yellow: "yellow"
        case .red: "red"
        case .unknown: "unknown"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.HealthReport.Reply.GetQuery {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case yellow
        case red
        case unknown
        case unavailable
        case other(String)
    }
}

extension ElasticElasticsearchContracts2.HealthReport.Reply.GetFeature.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "yellow": .yellow
            case "red": .red
            case "unknown": .unknown
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .yellow: "yellow"
        case .red: "red"
        case .unknown: "unknown"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.HealthReport.Reply.GetFeature {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case yellow
        case red
        case unknown
        case unavailable
        case other(String)
    }
}
