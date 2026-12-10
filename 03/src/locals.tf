locals {
  # Читаем содержимое файла с ключом
  public_ssh_key = file("~/.ssh/id_ed25519.pub") 
}
