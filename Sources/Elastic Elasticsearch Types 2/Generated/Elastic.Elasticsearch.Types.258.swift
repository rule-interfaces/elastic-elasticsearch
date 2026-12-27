public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsCharFilterTypes: Hashable, Sendable, JSON.Coded {
        public var analyzerTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var builtInAnalyzers: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var builtInCharFilters: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var builtInFilters: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var builtInTokenizers: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var charFilterTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var filterTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var tokenizerTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var synonyms: [String: Elastic.Elasticsearch.ClusterStatsSynonymsStats]
        public var multipleSynonymGraphFilters: Elastic.Elasticsearch.ClusterStatsMultipleSynonymGraphFilter?

        public init(
            analyzerTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            builtInAnalyzers: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            builtInCharFilters: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            builtInFilters: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            builtInTokenizers: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            charFilterTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            filterTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            tokenizerTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            synonyms: [String: Elastic.Elasticsearch.ClusterStatsSynonymsStats],
            multipleSynonymGraphFilters: Elastic.Elasticsearch.ClusterStatsMultipleSynonymGraphFilter? = nil
        ) {
            self.analyzerTypes = analyzerTypes
            self.builtInAnalyzers = builtInAnalyzers
            self.builtInCharFilters = builtInCharFilters
            self.builtInFilters = builtInFilters
            self.builtInTokenizers = builtInTokenizers
            self.charFilterTypes = charFilterTypes
            self.filterTypes = filterTypes
            self.tokenizerTypes = tokenizerTypes
            self.synonyms = synonyms
            self.multipleSynonymGraphFilters = multipleSynonymGraphFilters
        }
    }
}
