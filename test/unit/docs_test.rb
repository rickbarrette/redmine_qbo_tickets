#The MIT License (MIT)
#
#Copyright (c) 2016 - 2026 rick barrette
#
#Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
#
#The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
#
#THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

require File.expand_path('../test_helper', __dir__)

# The staff guide in doc/ is listed by redmine_qbo's {{qbo_doc_index}} (through the :qbo_docs hook)
class RedmineQboTicketsDocsTest < ActiveSupport::TestCase
  def test_the_guide_is_registered_with_redmine_qbo
    source = RedmineQbo::Docs.source('tickets')
    assert source, 'the :qbo_docs hook registers the guide'
    assert_equal File.expand_path('../../doc', __dir__), File.expand_path(source.path)
    assert source.pages.any?
    source.pages.each { |page| assert_match(/\A# \S/, page.text, "#{page.id} starts with its title") }
  end
end
