public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetDataStreamSettingsDataStreamSettings: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings
        public var effectiveSettings: Elastic.Elasticsearch.IndicesIndexSettings

        @inline(never)
        public init(name: String, settings: Elastic.Elasticsearch.IndicesIndexSettings, effectiveSettings: Elastic.Elasticsearch.IndicesIndexSettings) {
            self.name = name
            self.settings = settings
            self.effectiveSettings = effectiveSettings
        }
    }
}
