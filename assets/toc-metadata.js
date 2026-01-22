// Script para agregar metadatos al TOC en el margen derecho
document.addEventListener('DOMContentLoaded', function() {
  // Encontrar el TOC en el margen derecho
  const toc = document.getElementById('TOC');

  if (!toc) return;

  // Obtener metadatos del documento
  const meta = document.querySelector('script[type="application/ld+json"]');
  let metadata = {};

  if (meta) {
    try {
      metadata = JSON.parse(meta.textContent);
    } catch (e) {
      console.warn('Could not parse metadata');
    }
  }

  // Función para crear una sección de metadatos
  function createMetadataSection(title, content) {
    const section = document.createElement('div');
    section.className = 'toc-metadata-section';

    const titleEl = document.createElement('h3');
    titleEl.className = 'toc-metadata-title';
    titleEl.textContent = title;
    section.appendChild(titleEl);

    if (Array.isArray(content)) {
      const list = document.createElement('ul');
      list.className = 'toc-metadata-list';
      content.forEach(item => {
        const li = document.createElement('li');
        li.textContent = item;
        list.appendChild(li);
      });
      section.appendChild(list);
    } else {
      const text = document.createElement('p');
      text.className = 'toc-metadata-text';
      if (typeof content === 'object' && content.html) {
        text.innerHTML = content.html;
      } else {
        text.textContent = content;
      }
      section.appendChild(text);
    }

    return section;
  }

  // Obtener metadatos del dataset del documento
  const authorsIpa = window.quartoPagMeta?.['authors-ipa'];
  const contributors = window.quartoPageMeta?.contributors;
  const license = window.quartoPageMeta?.license;
  const gitDates = window.quartoPageMeta?.['git-dates'];
  const sourceFile = window.quartoPageMeta?.['source-file'];

  // Si no hay metadatos en window, intentar extraerlos del DOM
  const authorsFromMeta = document.querySelectorAll('meta[name="author"]');
  const authors = authorsIpa || Array.from(authorsFromMeta).map(el => el.content);

  // Agregar metadatos al TOC
  if (authors && authors.length > 0) {
    toc.appendChild(createMetadataSection('Authors', authors));
  }

  if (contributors && contributors.length > 0) {
    toc.appendChild(createMetadataSection('Contributors', contributors));
  }

  if (gitDates && gitDates.modified) {
    toc.appendChild(createMetadataSection('Last Modified', gitDates.modified));
  }

  if (license) {
    const licenseHtml = license.url
      ? `<a href="${license.url}" target="_blank">${license.text}</a>`
      : license.text;
    toc.appendChild(createMetadataSection('License', { html: licenseHtml }));
  }

  // Agregar enlaces de acción
  const actions = document.createElement('div');
  actions.className = 'toc-actions';

  const editLink = document.createElement('a');
  editLink.href = `https://github.com/kellymontano/diario-viaje-kelly-colombia/edit/main/${sourceFile || ''}`;
  editLink.className = 'toc-action-link';
  editLink.target = '_blank';
  editLink.innerHTML = '<i class="bi bi-github"></i> Edit this page';
  actions.appendChild(editLink);

  const issueLink = document.createElement('a');
  issueLink.href = 'https://github.com/kellymontano/diario-viaje-kelly-colombia/issues/new';
  issueLink.className = 'toc-action-link';
  issueLink.target = '_blank';
  issueLink.textContent = 'Report an issue';
  actions.appendChild(issueLink);

  toc.appendChild(actions);
});
