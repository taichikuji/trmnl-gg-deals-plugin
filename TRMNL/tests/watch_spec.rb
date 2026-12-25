RSpec.describe 'GG.deals Price Watch' do
  let(:games) do
    { '420' => 'half-life-2-episode-two', '620' => 'portal-2', '730' => 'counter-strike-2',
      '400' => 'portal' }.transform_values do |slug|
      { title: slug.tr('-', ' '), url: "https://gg.deals/game/#{slug}/",
        prices: { currency: 'EUR', currentRetail: '0.00', historicalRetail: '0.00',
                  currentKeyshops: nil, historicalKeyshops: '5.61' } }
    end
  end

  { 'full' => 4, 'half_horizontal' => 2, 'half_vertical' => 3, 'quadrant' => 1 }.each do |view, count|
    it "scans the first #{count} games in #{view} on the OG" do
      fields = { api_key: 'test&only', steam_ids: ' 620, ,620,420,730,400,999', region: 'es' }
      url = 'https://api.gg.deals/v1/prices/by-steam-app-id/?ids=620%2C420%2C730%2C400&region=es&key=test%26only'
      screen = trmnl.render(view:, device: 'og_png', custom_fields: fields,
                            mocks: { url => { json: { success: true, data: games } } })

      expect(screen).to have_no_overflow
      expect(screen).to have_css('.value.bg--black', text: '€ 0.00', count:)
      expect(screen).to have_css('.value', text: '—', count:)
      expected = %w[620 420 730 400].first(count).map { |id| games[id][:url] }
      expect(screen.qr_codes).to match_array(expected)
    end
  end

  %w[half_horizontal half_vertical].product(%i[landscape portrait]).each do |view, orientation|
    it "fits and scans all four games in #{view} on X in #{orientation}" do
      # The editor can switch the preview without providing a device to Liquid.
      screen = trmnl.render(view:, device: 'v2', orientation:, variables: { trmnl: { device: nil } },
                            data: { success: true, data: games })

      expect(screen).to have_no_overflow
      expect(screen).to have_css('.value.bg--black', text: '€ 0.00', count: 4)
      expect(screen).to have_css('.value', text: '—', count: 4)
      expect(screen.qr_codes).to match_array(games.values.map { |game| game[:url] })
    end
  end

  it 'fits long titles and links in the three stacked cards' do
    data = games.transform_values do |game|
      game.merge(title: 'Long game title with expansion packs and downloadable content',
                 url: game[:url] + 'complete-edition-with-all-expansion-packs-and-extra-content/')
    end
    screen = trmnl.render(view: 'half_vertical', device: 'og_png', data: { success: true, data: })
    expect(screen).to have_no_overflow
    expect(screen.qr_codes).to match_array(data.values.first(3).map { |game| game[:url] })
  end

  it 'keeps missing games in place and ignores unrelated links' do
    data = { '1' => nil, '420' => games['420'].merge(url: 'https://gg.deals.example/game/') }
    screen = trmnl.render(custom_fields: { steam_ids: '1,420' }, data: { success: true, data: })
    expect(screen).to have_text('Steam 1')
    expect(screen).to have_text('half life 2 episode two')
    expect(screen).to have_no_css('svg.qr-code')
  end

  it 'distinguishes an empty result from a failed poll' do
    expect(trmnl.render(data: { success: true, data: {} })).to have_text('No games found')
    expect(trmnl.render(data: { success: false, data: { code: 429 } })).to have_text('Rate limit reached')
  end
end
