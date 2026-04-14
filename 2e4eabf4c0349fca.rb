default['myapp']['package_name'] = 'nginx'

package node['myapp']['package_name'] do
  action :install
end
