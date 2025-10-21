job "hello-devops" {
  datacenters = ["dc1"]
  type = "service"
  
  group "app" {
    count = 1
    
    network {
      port "http" {
        static = 8080
      }
    }
    
    task "hello" {
      driver = "docker"
      
      config {
        image = "hello-devops:latest"
        ports = ["http"]
      }
      
      resources {
        cpu    = 100
        memory = 128
      }
      
      logs {
        max_files     = 3
        max_file_size = 10
      }
    }
    
    restart {
      attempts = 3
      interval = "5m"
      delay    = "25s"
      mode     = "delay"
    }
  }
}
