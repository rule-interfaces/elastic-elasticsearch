public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisConditionTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisConditionTokenFilter.TypeValue
        public var filter: [String]
        public var script: Elastic.Elasticsearch.Script
        public var version: String?

        public init(filter: [String], script: Elastic.Elasticsearch.Script, version: String? = nil) {
            self.filter = filter
            self.script = script
            self.version = version
            self.type = .condition
        }

        private init(type: Elastic.Elasticsearch.AnalysisConditionTokenFilter.TypeValue, filter: [String], script: Elastic.Elasticsearch.Script, version: String?) {
            self.type = type
            self.filter = filter
            self.script = script
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisConditionTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisConditionTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case condition
    }
}
