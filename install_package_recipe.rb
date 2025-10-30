# Chef recipe to install a package

# Install the 'curl' package
package 'curl' do
  action :install
end

# Example of installing a package with specific attributes
package 'vim' do
  action :install
  # You can specify version, options, etc.
end

# Install multiple packages
%w[wget git unzip].each do |pkg|
  package pkg do
    action :install
  end
end