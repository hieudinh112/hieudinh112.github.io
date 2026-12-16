// Keep the original single-page URLs useful when a section has its own page.
const sectionLinks = document.querySelectorAll('[data-section-page]');
function visitSectionPage() {
  for (const link of sectionLinks) {
    if (location.hash === '#' + link.dataset.sectionPage) {
      location.replace(link.href);
      return;
    }
  }
}
if (sectionLinks.length) {
  visitSectionPage();
  window.addEventListener('hashchange', visitSectionPage);
}

const controls = document.getElementById('paper-controls');
if (controls) {
  const search = document.getElementById('paper-search');
  const topic = document.getElementById('paper-topic');
  const status = document.getElementById('paper-status');
  const years = document.querySelectorAll('.paper-year');
  const papers = [...document.querySelectorAll('.paper-entry')].map(element => {
    const fields = element.querySelectorAll('h3, .paper-authors, .paper-venue, .paper-summary, .paper-topics');
    const text = [...fields].map(field => field.textContent).join(' ');
    return { element, text: (text + ' ' + element.dataset.year).toLowerCase() };
  });

  function filterPapers() {
    const query = search.value.trim().toLowerCase();
    let count = 0;
    for (const { element, text } of papers) {
      const matches = (!topic.value || topic.value === element.dataset.topic) && text.includes(query);
      element.hidden = !matches;
      if (matches) count++;
    }
    for (const year of years) {
      year.hidden = !year.querySelector('.paper-entry:not([hidden])');
    }
    if (!query && !topic.value) {
      status.textContent = '';
    } else if (count === 0) {
      status.textContent = 'No matching publications. Try another search or choose All works.';
    } else {
      status.textContent = count + (count === 1 ? ' publication' : ' publications');
    }
  }

  controls.hidden = false;
  search.addEventListener('input', filterPapers);
  topic.addEventListener('change', filterPapers);
  filterPapers();
}

for (const button of document.querySelectorAll('.copy-citation')) {
  button.hidden = false;
  button.addEventListener('click', async () => {
    const citation = button.closest('.paper-citation');
    const code = citation.querySelector('code');
    const status = citation.querySelector('.copy-status');
    try {
      await navigator.clipboard.writeText(code.textContent.trim());
      status.textContent = 'Copied.';
    } catch {
      const range = document.createRange();
      range.selectNodeContents(code);
      const selection = window.getSelection();
      selection.removeAllRanges();
      selection.addRange(range);
      status.textContent = 'Citation selected. Use your browser’s Copy command.';
    }
  });
}
