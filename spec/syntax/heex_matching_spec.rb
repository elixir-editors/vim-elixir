# frozen_string_literal: true

require 'spec_helper'

# https://github.com/elixir-editors/vim-elixir/issues/567
describe 'HEEx tag highlighting and % matching' do
  let(:content) do
    <<~EOF
      <div class="flex">
        <%= if @show do %>
          <button class="py-2">
            Comment
          </button>
        <% else %>
          <br />
        <% end %>
      </div>
    EOF
  end

  before(:each) do
    VIM.command('packadd matchit')
  end

  # The file name needs an inner .html extension: the shared .fixture.heex
  # buffer would be read as having the subtype "fixture" instead of HTML.
  let(:buffer) { Buffer.new(VIM, 'html.heex') }

  # Returns the line number % lands on, starting from the first match of pattern
  def jump_from(pattern)
    File.write('.fixture.html.heex', content)
    VIM.edit('.fixture.html.heex')
    VIM.command('call cursor(1, 1)')
    VIM.command("call search(#{pattern.inspect}, 'c')")
    VIM.normal('%')
    VIM.echo("line('.')").to_i
  end

  it 'highlights HTML tags' do
    expect(buffer.syntax(content, 'button')).to include('htmlTagName')
    expect(buffer.syntax(content, 'class')).to include('htmlArg')
  end

  it 'jumps between opening and closing HTML tags' do
    expect(jump_from('div')).to eq(9)
    expect(jump_from('button')).to eq(5)
  end

  it 'jumps between Elixir do, else and end' do
    expect(jump_from('do')).to eq(6)
    expect(jump_from('else')).to eq(8)
    expect(jump_from('end')).to eq(2)
  end
end
