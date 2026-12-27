public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmInvocation: Hashable, Sendable, JSON.Coded {
        public var snapshotName: String
        public var time: Elastic.Elasticsearch.DateTime

        public init(snapshotName: String, time: Elastic.Elasticsearch.DateTime) {
            self.snapshotName = snapshotName
            self.time = time
        }
    }
}
