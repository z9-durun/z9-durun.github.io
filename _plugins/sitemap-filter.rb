# 검색 지도에는 읽을 거리가 있는 페이지만 넣는다. 글이 한두 개뿐인 태그 목록과 2쪽부터의 목록은 뺀다.
Jekyll::Hooks.register :site, :pre_render do |site|
  site.pages.each do |page|
    page.data['sitemap'] = false if page.url.match?(%r{\A/(tags/.+|page\d+/?)})
  end
end
