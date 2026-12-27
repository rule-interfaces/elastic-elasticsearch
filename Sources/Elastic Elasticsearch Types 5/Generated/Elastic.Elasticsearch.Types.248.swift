public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPredicateTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPredicateTokenFilter.TypeValue
        public var script: Elastic.Elasticsearch.Script
        public var version: String?

        public init(script: Elastic.Elasticsearch.Script, version: String? = nil) {
            self.script = script
            self.version = version
            self.type = .predicateTokenFilter
        }

        private init(type: Elastic.Elasticsearch.AnalysisPredicateTokenFilter.TypeValue, script: Elastic.Elasticsearch.Script, version: String?) {
            self.type = type
            self.script = script
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPredicateTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPredicateTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predicateTokenFilter = "predicate_token_filter"
    }
}
