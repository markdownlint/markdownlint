require_relative 'setup_tests'
require 'tmpdir'

class TestDoc < Minitest::Test
  def test_filename_is_kept_as_given
    Dir.mktmpdir do |dir|
      Dir.chdir(dir) do
        File.write('doc.md', "# Hello\n")
        doc = MarkdownLint::Doc.new_from_file('doc.md', :filename => 'other.md')
        assert_equal('doc.md', doc.filename)
      end
    end
  end

  def test_filename_cannot_be_changed
    filename = +'doc.md'
    doc = MarkdownLint::Doc.new("# Hello\n", :filename => filename)
    assert_raises(FrozenError) { doc.filename.replace('other.md') }
    filename.replace('other.md')
    assert_equal('doc.md', doc.filename)
  end

  def test_filename_of_a_string
    assert_nil(MarkdownLint::Doc.new("# Hello\n").filename)
  end
end
