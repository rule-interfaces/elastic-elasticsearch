public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityScripted: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityScripted.TypeValue
        public var script: Elastic.Elasticsearch.Script
        public var weightScript: Elastic.Elasticsearch.Script?

        public init(script: Elastic.Elasticsearch.Script, weightScript: Elastic.Elasticsearch.Script? = nil) {
            self.script = script
            self.weightScript = weightScript
            self.type = .scripted
        }

        private init(type: Elastic.Elasticsearch.IndicesSettingsSimilarityScripted.TypeValue, script: Elastic.Elasticsearch.Script, weightScript: Elastic.Elasticsearch.Script?) {
            self.type = type
            self.script = script
            self.weightScript = weightScript
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityScripted.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityScripted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scripted
    }
}
