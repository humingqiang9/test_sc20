# Chef Resource para gestionar archivos
# Este recurso personalizado proporciona una interfaz unificada para gestionar archivos

property :path, String, name_property: true
property :content, String, default: nil
property :mode, String, default: '0644'
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :action, Symbol, default: :create

actions :create, :delete, :modify, :manage

default_action :create

def whyrun_supported?
  true
end

action :create do
  converge_by "Create file #{new_resource.path}" do
    # Verificar si el archivo existe
    if ::File.exist?(new_resource.path)
      Chef::Log.info "File #{new_resource.path} already exists. Modifying if needed."
      modify_file
    else
      # Crear directorio padre si no existe
      parent_dir = ::File.dirname(new_resource.path)
      directory parent_dir do
        recursive true
      end
      
      # Crear el archivo con el contenido proporcionado
      file new_resource.path do
        content new_resource.content || ''
        mode new_resource.mode
        owner new_resource.owner
        group new_resource.group
        action :create
      end
      new_resource.updated_by_last_action(true)
    end
  end
end

action :delete do
  converge_by "Delete file #{new_resource.path}" do
    if ::File.exist?(new_resource.path)
      ::File.delete(new_resource.path)
      new_resource.updated_by_last_action(true)
    end
  end
end

action :modify do
  converge_by "Modify file #{new_resource.path}" do
    modify_file
  end
end

action :manage do
  converge_by "Manage file #{new_resource.path}" do
    if ::File.exist?(new_resource.path)
      modify_file
    else
      create_file
    end
  end
end

private

def modify_file
  file new_resource.path do
    content new_resource.content if new_resource.content
    mode new_resource.mode if new_resource.mode
    owner new_resource.owner if new_resource.owner
    group new_resource.group if new_resource.group
    action :create
  end
end

def create_file
  parent_dir = ::File.dirname(new_resource.path)
  directory parent_dir do
    recursive true
  end
  
  file new_resource.path do
    content new_resource.content || ''
    mode new_resource.mode
    owner new_resource.owner
    group new_resource.group
    action :create
  end
end
