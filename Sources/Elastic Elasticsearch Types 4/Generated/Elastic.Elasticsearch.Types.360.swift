public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettingsIngest: Hashable, Sendable, JSON.Coded {
        public var attachment: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var append: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var csv: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var convert: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var date: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var dateIndexName: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var dotExpander: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var enrich: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var fail: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var foreach: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var json: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var userAgent: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var kv: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var geoip: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var grok: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var gsub: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var join: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var lowercase: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var remove: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var rename: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var script: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var set: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var sort: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var split: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var trim: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var uppercase: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var urldecode: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var bytes: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var dissect: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var setSecurityUser: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var pipeline: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var drop: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var circle: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?
        public var inference: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo?

        @inline(never)
        public init(
            attachment: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            append: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            csv: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            convert: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            date: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            dateIndexName: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            dotExpander: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            enrich: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            fail: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            foreach: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            json: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            userAgent: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            kv: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            geoip: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            grok: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            gsub: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            join: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            lowercase: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            remove: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            rename: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            script: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            set: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            sort: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            split: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            trim: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            uppercase: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            urldecode: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            bytes: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            dissect: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            setSecurityUser: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            pipeline: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            drop: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            circle: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil,
            inference: Elastic.Elasticsearch.NodesInfoNodeInfoIngestInfo? = nil
        ) {
            self.attachment = attachment
            self.append = append
            self.csv = csv
            self.convert = convert
            self.date = date
            self.dateIndexName = dateIndexName
            self.dotExpander = dotExpander
            self.enrich = enrich
            self.fail = fail
            self.foreach = foreach
            self.json = json
            self.userAgent = userAgent
            self.kv = kv
            self.geoip = geoip
            self.grok = grok
            self.gsub = gsub
            self.join = join
            self.lowercase = lowercase
            self.remove = remove
            self.rename = rename
            self.script = script
            self.set = set
            self.sort = sort
            self.split = split
            self.trim = trim
            self.uppercase = uppercase
            self.urldecode = urldecode
            self.bytes = bytes
            self.dissect = dissect
            self.setSecurityUser = setSecurityUser
            self.pipeline = pipeline
            self.drop = drop
            self.circle = circle
            self.inference = inference
        }
    }
}
