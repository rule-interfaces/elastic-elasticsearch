public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Scripts.Painless {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Execute: Execute.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Scripts.Painless.Execute.Reply.Get
            func callAsFunction(
                _ request: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Scripts.Painless.Execute.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_scripts/painless/_execute"
        HTTP.Body.json(ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_scripts/painless/_execute"
        HTTP.Body.json(ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var context: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get.Context?
        public var contextSetup: Elastic.Elasticsearch.ScriptsPainlessExecutePainlessContextSetup?
        public var script: Elastic.Elasticsearch.Script?

        public init(
            context: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get.Context? = nil,
            contextSetup: Elastic.Elasticsearch.ScriptsPainlessExecutePainlessContextSetup? = nil,
            script: Elastic.Elasticsearch.Script? = nil
        ) {
            self.context = context
            self.contextSetup = contextSetup
            self.script = script
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var context: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction.Context?
        public var contextSetup: Elastic.Elasticsearch.ScriptsPainlessExecutePainlessContextSetup?
        public var script: Elastic.Elasticsearch.Script?

        public init(
            context: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction.Context? = nil,
            contextSetup: Elastic.Elasticsearch.ScriptsPainlessExecutePainlessContextSetup? = nil,
            script: Elastic.Elasticsearch.Script? = nil
        ) {
            self.context = context
            self.contextSetup = contextSetup
            self.script = script
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: JSON

        public init(result: JSON) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var result: JSON

        public init(result: JSON) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "painless_test": .painlessTest
            case "filter": .filter
            case "score": .score
            case "boolean_field": .booleanField
            case "date_field": .dateField
            case "double_field": .doubleField
            case "geo_point_field": .geoPointField
            case "ip_field": .ipField
            case "keyword_field": .keywordField
            case "long_field": .longField
            case "composite_field": .compositeField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .painlessTest: "painless_test"
        case .filter: "filter"
        case .score: "score"
        case .booleanField: "boolean_field"
        case .dateField: "date_field"
        case .doubleField: "double_field"
        case .geoPointField: "geo_point_field"
        case .ipField: "ip_field"
        case .keywordField: "keyword_field"
        case .longField: "long_field"
        case .compositeField: "composite_field"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case painlessTest
        case filter
        case score
        case booleanField
        case dateField
        case doubleField
        case geoPointField
        case ipField
        case keywordField
        case longField
        case compositeField
        case other(String)
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "painless_test": .painlessTest
            case "filter": .filter
            case "score": .score
            case "boolean_field": .booleanField
            case "date_field": .dateField
            case "double_field": .doubleField
            case "geo_point_field": .geoPointField
            case "ip_field": .ipField
            case "keyword_field": .keywordField
            case "long_field": .longField
            case "composite_field": .compositeField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .painlessTest: "painless_test"
        case .filter: "filter"
        case .score: "score"
        case .booleanField: "boolean_field"
        case .dateField: "date_field"
        case .doubleField: "double_field"
        case .geoPointField: "geo_point_field"
        case .ipField: "ip_field"
        case .keywordField: "keyword_field"
        case .longField: "long_field"
        case .compositeField: "composite_field"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case painlessTest
        case filter
        case score
        case booleanField
        case dateField
        case doubleField
        case geoPointField
        case ipField
        case keywordField
        case longField
        case compositeField
        case other(String)
    }
}
