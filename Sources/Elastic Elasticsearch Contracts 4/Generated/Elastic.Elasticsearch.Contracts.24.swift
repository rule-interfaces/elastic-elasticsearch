public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KnnEval: KnnEval.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts4.KnnEval.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts4.KnnEval.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.KnnEval.Reply.Get
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.KnnEval.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval: HTTP.Interface {}

extension ElasticElasticsearchContracts4.KnnEval.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_knn_eval"
        HTTP.Query.form(ElasticElasticsearchContracts4.KnnEval.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.KnnEval.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts4.KnnEval.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_knn_eval"
        HTTP.Query.form(ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts4.KnnEval {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.KnnEval.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ignoreUnavailable: Bool?
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var waitForCompletion: Bool?

        public init(ignoreUnavailable: Bool? = nil, allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, waitForCompletion: Bool? = nil) {
            self.ignoreUnavailable = ignoreUnavailable
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var k: Int64
        public var querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySource
        public var knnSettings: [Elastic.Elasticsearch.KnnEvalKnnEvalSettings]
        public var baseline: Elastic.Elasticsearch.KnnEvalKnnEvalSettings?
        public var allowExactBaseline: Bool?

        public init(
            field: String,
            k: Int64,
            querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySource,
            knnSettings: [Elastic.Elasticsearch.KnnEvalKnnEvalSettings],
            baseline: Elastic.Elasticsearch.KnnEvalKnnEvalSettings? = nil,
            allowExactBaseline: Bool? = nil
        ) {
            self.field = field
            self.k = k
            self.querySource = querySource
            self.knnSettings = knnSettings
            self.baseline = baseline
            self.allowExactBaseline = allowExactBaseline
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var ignoreUnavailable: Bool?
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var waitForCompletion: Bool?

        public init(ignoreUnavailable: Bool? = nil, allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, waitForCompletion: Bool? = nil) {
            self.ignoreUnavailable = ignoreUnavailable
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var k: Int64
        public var querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySource
        public var knnSettings: [Elastic.Elasticsearch.KnnEvalKnnEvalSettings]
        public var baseline: Elastic.Elasticsearch.KnnEvalKnnEvalSettings?
        public var allowExactBaseline: Bool?

        public init(
            field: String,
            k: Int64,
            querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySource,
            knnSettings: [Elastic.Elasticsearch.KnnEvalKnnEvalSettings],
            baseline: Elastic.Elasticsearch.KnnEvalKnnEvalSettings? = nil,
            allowExactBaseline: Bool? = nil
        ) {
            self.field = field
            self.k = k
            self.querySource = querySource
            self.knnSettings = knnSettings
            self.baseline = baseline
            self.allowExactBaseline = allowExactBaseline
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.KnnEval.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary?
        public var baseline: Elastic.Elasticsearch.KnnEvalKnnEvalReportedSettings?
        public var baselineTookMs: Int64?
        public var baselineVectorOps: Int64?
        public var baselineVectorOpsKind: ElasticElasticsearchContracts4.KnnEval.Reply.Get.BaselineVectorOpsKind?
        public var results: [Elastic.Elasticsearch.KnnEvalKnnEvalResult]?
        public var failures: [String: Elastic.Elasticsearch.KnnEvalKnnEvalFailure]?
        public var task: String?

        public init(
            querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary? = nil,
            baseline: Elastic.Elasticsearch.KnnEvalKnnEvalReportedSettings? = nil,
            baselineTookMs: Int64? = nil,
            baselineVectorOps: Int64? = nil,
            baselineVectorOpsKind: ElasticElasticsearchContracts4.KnnEval.Reply.Get.BaselineVectorOpsKind? = nil,
            results: [Elastic.Elasticsearch.KnnEvalKnnEvalResult]? = nil,
            failures: [String: Elastic.Elasticsearch.KnnEvalKnnEvalFailure]? = nil,
            task: String? = nil
        ) {
            self.querySource = querySource
            self.baseline = baseline
            self.baselineTookMs = baselineTookMs
            self.baselineVectorOps = baselineVectorOps
            self.baselineVectorOpsKind = baselineVectorOpsKind
            self.results = results
            self.failures = failures
            self.task = task
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary?
        public var baseline: Elastic.Elasticsearch.KnnEvalKnnEvalReportedSettings?
        public var baselineTookMs: Int64?
        public var baselineVectorOps: Int64?
        public var baselineVectorOpsKind: ElasticElasticsearchContracts4.KnnEval.Reply.CallAsFunction.BaselineVectorOpsKind?
        public var results: [Elastic.Elasticsearch.KnnEvalKnnEvalResult]?
        public var failures: [String: Elastic.Elasticsearch.KnnEvalKnnEvalFailure]?
        public var task: String?

        public init(
            querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary? = nil,
            baseline: Elastic.Elasticsearch.KnnEvalKnnEvalReportedSettings? = nil,
            baselineTookMs: Int64? = nil,
            baselineVectorOps: Int64? = nil,
            baselineVectorOpsKind: ElasticElasticsearchContracts4.KnnEval.Reply.CallAsFunction.BaselineVectorOpsKind? = nil,
            results: [Elastic.Elasticsearch.KnnEvalKnnEvalResult]? = nil,
            failures: [String: Elastic.Elasticsearch.KnnEvalKnnEvalFailure]? = nil,
            task: String? = nil
        ) {
            self.querySource = querySource
            self.baseline = baseline
            self.baselineTookMs = baselineTookMs
            self.baselineVectorOps = baselineVectorOps
            self.baselineVectorOpsKind = baselineVectorOpsKind
            self.results = results
            self.failures = failures
            self.task = task
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval.Reply.Get.BaselineVectorOpsKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_precision_scan": .fullPrecisionScan
            case "quantized_visit_plus_rescore": .quantizedVisitPlusRescore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullPrecisionScan: "full_precision_scan"
        case .quantizedVisitPlusRescore: "quantized_visit_plus_rescore"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval.Reply.Get {
    public enum BaselineVectorOpsKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullPrecisionScan
        case quantizedVisitPlusRescore
        case other(String)
    }
}

extension ElasticElasticsearchContracts4.KnnEval.Reply.CallAsFunction.BaselineVectorOpsKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_precision_scan": .fullPrecisionScan
            case "quantized_visit_plus_rescore": .quantizedVisitPlusRescore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullPrecisionScan: "full_precision_scan"
        case .quantizedVisitPlusRescore: "quantized_visit_plus_rescore"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts4.KnnEval.Reply.CallAsFunction {
    public enum BaselineVectorOpsKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullPrecisionScan
        case quantizedVisitPlusRescore
        case other(String)
    }
}
