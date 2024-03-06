# cloud-1

Automated deployment on a remote server.


## Summary

This project's design is to automate the deployment of a containerized WordPress instance to multiple remote servers.

I utilize Ansible, an open-source automation tool, to streamline the installation of Docker and deploy the Docker Compose.


## Subject

[The subject can be found here.](/assets/subject.pdf)


## Usage

1. [Install Ansible.](https://docs.ansible.com/ansible/latest/installation_guide/index.html)

2. Create the file `.secrets.yaml` at the project's root. And fill it in following the template.

4. Update the Ansible inventory (`./ansible/inventory/inventory.yaml`) with your hosts and SSH key.

5. Deploy and build the containers by running the `main` playbook:
```sh
ansible-playbook main.yaml
```

6. Take down and destroy the containers by running the `down` playbook:
```sh
ansible-playbook ./ansible/playbooks/down.yaml
```

## Limitations

The project's objective is to ship containerized WordPress instances that includes the database.

However, a real-world use case scenario could involve deploying multiple WordPress instances without individual databases and using a load balancer to distribute the load between these instances while sharing the same data.
