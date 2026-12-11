# frozen_string_literal: true

require 'spec_helper'

describe 'fluentbit::repo::debian' do
  on_supported_os.each do |os, os_facts|
    context "on #{os}" do
      case os_facts[:os]['family']
      when 'Debian'
        let(:facts) { os_facts }

        let(:params) do
          {
            key_location: 'https://packages.fluentbit.io/fluentbit.key',
          }
        end

        it { is_expected.to contain_class('apt') }

        it {
          is_expected.to contain_apt__source('fluentbit').with(
            location: "https://packages.fluentbit.io/#{os_facts[:os]['distro']['id'].downcase}/#{os_facts[:os]['distro']['codename']}",
            release: os_facts[:os]['distro']['codename'],
            key: {
              'name' => 'fluentbit.asc',
              'source' => 'https://packages.fluentbit.io/fluentbit.key',
            },
          )
        }

        it { is_expected.not_to contain_apt__key('Add key: C3C0A28534B9293EAF51FABD9F9DDC083888C1CD from Apt::Source fluentbit') }

        it {
          is_expected.to contain_apt__keyring('fluentbit.asc').with(
            source: 'https://packages.fluentbit.io/fluentbit.key',
          )
        }

        it {
          is_expected.to contain_apt__setting('list-fluentbit').with_content(
            %r{\[signed-by=/etc/apt/keyrings/fluentbit.asc\]},
          )
        }
      end
    end
  end
end
