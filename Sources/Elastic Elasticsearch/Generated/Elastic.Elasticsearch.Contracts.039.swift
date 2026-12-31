public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct SearchableSnapshots: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var searchableSnapshots: Elastic.Elasticsearch.Path.SearchableSnapshots { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots {
    public struct Cache: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots {
    public var cache: Elastic.Elasticsearch.Path.SearchableSnapshots.Cache { .init(contract: contract) }
}
