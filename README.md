<!-- Improved compatibility of back to top link: See: https://github.com/othneildrew/Best-README-Template/pull/73 -->
<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
<!--
*** I'm using markdown "reference style" links for readability.
*** Reference links are enclosed in brackets [ ] instead of parentheses ( ).
*** See the bottom of this document for the declaration of the reference variables
*** for contributors-url, forks-url, etc. This is an optional, concise syntax you may use.
*** https://www.markdownguide.org/basic-syntax/#reference-style-links
-->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![LinkedIn][linkedin-shield]][linkedin-url]



<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://github.com/tumtum73/homelab">
    <img src="images/logo.png" alt="Logo" width="80" height="80">
  </a>

<h3 align="center">Steve "tumtum" Correia's Home Lab</h3>

  <p align="center">
    Home Lab Documentation
    <br />
    <a href="https://github.com/tumtum73/homelab"><strong>Explore the docs »</strong></a>
    <br />
    <br />
    <a href="https://github.com/tumtum73/homelab">View Demo</a>
    ·
    <a href="https://github.com/tumtum73/homelab/issues/new?labels=bug&template=bug-report---.md">Report Bug</a>
    ·
    <a href="https://github.com/tumtum73/homelab/issues/new?labels=enhancement&template=feature-request---.md">Request Feature</a>
  </p>
</div>



<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
    <li><a href="#acknowledgments">Acknowledgments</a></li>
  </ol>
</details>



<!-- ABOUT THE PROJECT -->
## About The Project

This is a repository to document the Home Lab based on a Medium article I read titled [Homelab #16: ExternalSecrets, DevSecOps, and GitOps](https://secnate.medium.com/homelab-16-externalsecrets-devsecops-and-gitops-0018c48eaa8c).  That was my starting point and this document will be updated as I implement the lab and enhance it.

<p align="right">(<a href="#readme-top">back to top</a>)</p>



### Built With
* [![VSCode][VSCode]][VSCode-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- GETTING STARTED -->
## Getting Started

This is an example of how you may give instructions on setting up your project locally.
To get a local copy up and running follow these simple example steps.  I am using a Windows System so my instructions pertain to that platform.

### Prerequisites

* Windows Services for Linux (WSL)
  ```sh
  wsl --install
  ```
* K3s - in the WSL terminal
  ```sh
  curl -sfL https://get.k3s.io | sh -
  ```
* kubectl - next we want to configure the system to allow kubectl commands without requiring sudo access.  First, the "mkdir -p ~/.kube" command created the hidden .kube directory in my home folder. Then, the "sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config' command copied the powerful original admin kubeconfig file into the ~/.kube/config directory. Then, the "sudo chown $USER:$USER ~/.kube/config" command changed the ownership of the file from root to my username — ensuring that I could read the file and run Kubernetes commands seamlessly without the sudo keyword.  Then list the file to ensure it is owned by you.
  ```sh
  mkdir -p ~/.kube
  cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
  sudo chown $USER:$USER ~/.kube/config
  ls -la ~/.kube/config
  ```

### Installation

1. Clone the repo
   ```sh
   git clone https://github.com/tumtum73/homelab.git
   ```
2. Change git remote url to avoid accidental pushes to base project
   ```sh
   git remote set-url origin [your username/repo]
   git remote -v # confirm the changes
   ```
3.  Install Helm Charts
   ```sh
   curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-4
   chmod +x get_helm.sh
   ./get_helm.sh
   ```
5. Kubernetes Secrets Operator - ToDo

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- USAGE EXAMPLES -->
## Usage

Use this space to show useful examples of how a project can be used. Additional screenshots, code examples and demos work well in this space. You may also link to more resources.

_For more examples, please refer to the [Documentation](https://example.com)_

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- ROADMAP -->
## Roadmap

- [ ] Feature 1
- [ ] Feature 2
- [ ] Feature 3
    - [ ] Nested Feature

See the [open issues](https://github.com/tumtum73/homelab/issues) for a full list of proposed features (and known issues).

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- CONTRIBUTING -->
## Contributing

Contributions are not welcome.  This is my project copied from someone else.  You are welcome to copy/fork the project and identify issues you may find but I retain all discretion to incorporate or not.  Thank you in advance.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Top contributors:

<a href="https://github.com/tumtum73/homelab/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=tumtum73/homelab" alt="contrib.rocks image" />
</a>



<!-- LICENSE -->
## License

Distributed under the MIT-0 License. See [LICENSE.txt](LICENSE.txt) for more information.

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- CONTACT -->
## Contact

X - [@tumtum73](https://twitter.com/tumtum73) <br/>
Email - [tumtum73@gmail.com](tumtum73@gmail.com) <br/>
Project Link: [https://github.com/tumtum73/homelab](https://github.com/tumtum73/homelab) <br/>

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->
[contributors-shield]: https://img.shields.io/github/contributors/tumtum73/homelab?style=for-the-badge?style=for-the-badge
[contributors-url]: https://github.com/tumtum73/homelab/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/tumtum73/homelab.svg?style=for-the-badge
[forks-url]: https://github.com/tumtum73/homelab/network/members
[stars-shield]: https://img.shields.io/github/stars/tumtum73/homelab.svg?style=for-the-badge
[stars-url]: https://github.com/tumtum73/homelab/stargazers
[issues-shield]: https://img.shields.io/github/issues/tumtum73/homelab.svg?style=for-the-badge
[issues-url]: https://github.com/tumtum73/homelab/issues
[license-shield]: https://img.shields.io/github/license/tumtum73/homelab.svg?style=for-the-badge
[license-url]: https://github.com/tumtum73/homelab/blob/main/LICENSE.txt
[linkedin-shield]: https://img.shields.io/badge/-LinkedIn-black.svg?style=for-the-badge&logo=linkedin&colorB=555
[linkedin-url]: https://linkedin.com/in/stephen-correia/
[product-screenshot]: images/screenshot.png
[Next.js]: https://img.shields.io/badge/next.js-000000?style=for-the-badge&logo=nextdotjs&logoColor=white
[Next-url]: https://nextjs.org/
[React.js]: https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB
[React-url]: https://reactjs.org/
[VSCode]: https://img.shields.io/badge/Visual_Studio_Code-0078D4?style=for-the-badge&logo=vscode&logoColor=61DAFB
[VSCode-url]: https://code.visualstudio.com/docs/getstarted/overview
[Vue.js]: https://img.shields.io/badge/Vue.js-35495E?style=for-the-badge&logo=vuedotjs&logoColor=4FC08D
[Vue-url]: https://vuejs.org/
[Angular.io]: https://img.shields.io/badge/Angular-DD0031?style=for-the-badge&logo=angular&logoColor=white
[Angular-url]: https://angular.io/
[Svelte.dev]: https://img.shields.io/badge/Svelte-4A4A55?style=for-the-badge&logo=svelte&logoColor=FF3E00
[Svelte-url]: https://svelte.dev/
[Laravel.com]: https://img.shields.io/badge/Laravel-FF2D20?style=for-the-badge&logo=laravel&logoColor=white
[Laravel-url]: https://laravel.com
[Bootstrap.com]: https://img.shields.io/badge/Bootstrap-563D7C?style=for-the-badge&logo=bootstrap&logoColor=white
[Bootstrap-url]: https://getbootstrap.com
[JQuery.com]: https://img.shields.io/badge/jQuery-0769AD?style=for-the-badge&logo=jquery&logoColor=white
[JQuery-url]: https://jquery.com






