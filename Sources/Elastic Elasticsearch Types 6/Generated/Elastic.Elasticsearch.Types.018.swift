public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesPutDataStreamSettingsUpdatedDataStreamSettings: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var appliedToDataStream: Bool
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings
        public var effectiveSettings: Elastic.Elasticsearch.IndicesIndexSettings
        public var indexSettingsResults: Elastic.Elasticsearch.IndicesPutDataStreamSettingsIndexSettingResults
        public var error: String?

        @inline(never)
        public init(
            name: String,
            appliedToDataStream: Bool,
            settings: Elastic.Elasticsearch.IndicesIndexSettings,
            effectiveSettings: Elastic.Elasticsearch.IndicesIndexSettings,
            indexSettingsResults: Elastic.Elasticsearch.IndicesPutDataStreamSettingsIndexSettingResults,
            error: String? = nil
        ) {
            self.name = name
            self.appliedToDataStream = appliedToDataStream
            self.settings = settings
            self.effectiveSettings = effectiveSettings
            self.indexSettingsResults = indexSettingsResults
            self.error = error
        }
    }
}
