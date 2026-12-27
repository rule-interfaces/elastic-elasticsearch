public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermvectorsFieldStatistics: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var sumDocFreq: Int64
        public var sumTtf: Int64

        public init(docCount: Int64, sumDocFreq: Int64, sumTtf: Int64) {
            self.docCount = docCount
            self.sumDocFreq = sumDocFreq
            self.sumTtf = sumTtf
        }
    }
}
